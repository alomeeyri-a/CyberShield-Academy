using System;
using System.Configuration;
using System.Data.SqlClient;

namespace CyberShieldAcademy
{
    public partial class Lesson : System.Web.UI.Page
    {
        private string ConnStr
        {
            get { return ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            int lessonId;
            if (!int.TryParse(Request.QueryString["id"], out lessonId))
            {
                Response.Redirect("~/Courses.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadLesson(lessonId);
            }
        }

        // ---------- DISPLAY one lesson (loaded by ?id=) ----------
        private void LoadLesson(int lessonId)
        {
            int courseId, lessonOrder;
            bool isPreview;
            string title, content, imageUrl, videoUrl, courseTitle;

            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT l.CourseID, l.Title, l.Content, l.ImageUrl, l.VideoUrl, l.LessonOrder, l.IsPreview, c.Title AS CourseTitle " +
                "FROM Lessons l INNER JOIN Courses c ON c.CourseID = l.CourseID WHERE l.LessonID=@LessonID", con))
            {
                cmd.Parameters.AddWithValue("@LessonID", lessonId);
                con.Open();
                using (SqlDataReader r = cmd.ExecuteReader())
                {
                    if (!r.Read())
                    {
                        Response.Redirect("~/Courses.aspx");
                        return;
                    }
                    courseId = Convert.ToInt32(r["CourseID"]);
                    title = r["Title"].ToString();
                    content = r["Content"].ToString();
                    imageUrl = r["ImageUrl"] == DBNull.Value ? "" : r["ImageUrl"].ToString();
                    videoUrl = r["VideoUrl"] == DBNull.Value ? "" : r["VideoUrl"].ToString();
                    lessonOrder = Convert.ToInt32(r["LessonOrder"]);
                    isPreview = Convert.ToBoolean(r["IsPreview"]);
                    courseTitle = r["CourseTitle"].ToString();
                }
            }

            // Breadcrumb: Courses > Course > Lesson
            lnkCourse.Text = Server.HtmlEncode(courseTitle);
            lnkCourse.NavigateUrl = "~/CourseDetails.aspx?id=" + courseId;
            lblCrumb.Text = Server.HtmlEncode(title);
            Page.Title = title;

            // ---------- Access control ----------
            // Preview lessons: everyone. Other lessons: logged-in AND enrolled (admin can always view).
            if (!isPreview)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("~/Login.aspx");   // guest -> login
                    return;
                }
                bool isAdmin = Convert.ToString(Session["Role"]) == "Admin";
                if (!isAdmin && !IsEnrolled(courseId))
                {
                    pnlLocked.Visible = true;
                    lnkEnrol.NavigateUrl = "~/CourseDetails.aspx?id=" + courseId;
                    return;
                }
            }

            pnlLesson.Visible = true;

            // Title + text (HtmlEncode first, then turn line breaks into <br /> so paragraphs show correctly)
            lblTitle.Text = Server.HtmlEncode(title);
            litContent.Text = Server.HtmlEncode(content).Replace("\r\n", "\n").Replace("\n", "<br />");

            // Image inside <figure>
            if (string.IsNullOrEmpty(imageUrl))
            {
                figLesson.Visible = false;
            }
            else
            {
                imgLesson.ImageUrl = imageUrl;
                imgLesson.AlternateText = title;
                lblCaption.Text = Server.HtmlEncode(title);
            }

            // Video
            litVideo.Text = BuildVideoHtml(videoUrl);

            // Previous / Next buttons
            SetupNavigation(courseId, lessonOrder);
        }

        // Is the logged-in member enrolled in this course?
        private bool IsEnrolled(int courseId)
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT COUNT(*) FROM Enrollments WHERE UserID=@UserID AND CourseID=@CourseID", con))
            {
                cmd.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["UserID"]));
                cmd.Parameters.AddWithValue("@CourseID", courseId);
                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar()) > 0;
            }
        }

        // ---------- Previous / Next: find the neighbouring lesson by LessonOrder ----------
        private void SetupNavigation(int courseId, int lessonOrder)
        {
            // Previous = biggest order smaller than the current one
            object prevId = GetNeighbour(
                "SELECT TOP 1 LessonID FROM Lessons WHERE CourseID=@CourseID AND LessonOrder < @Order ORDER BY LessonOrder DESC",
                courseId, lessonOrder);
            // Next = smallest order bigger than the current one
            object nextId = GetNeighbour(
                "SELECT TOP 1 LessonID FROM Lessons WHERE CourseID=@CourseID AND LessonOrder > @Order ORDER BY LessonOrder ASC",
                courseId, lessonOrder);

            lnkPrev.Visible = (prevId != null);
            lnkNext.Visible = (nextId != null);
            if (prevId != null) lnkPrev.NavigateUrl = "~/Lesson.aspx?id=" + prevId;
            if (nextId != null) lnkNext.NavigateUrl = "~/Lesson.aspx?id=" + nextId;
        }

        private object GetNeighbour(string sql, int courseId, int lessonOrder)
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@CourseID", courseId);
                cmd.Parameters.AddWithValue("@Order", lessonOrder);
                con.Open();
                return cmd.ExecuteScalar();   // null when there is no previous / next lesson
            }
        }

        // ---------- Video: YouTube iframe or HTML5 <video> ----------
        private string BuildVideoHtml(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return "";   // lesson without video

            string youtubeId = GetYouTubeId(url);
            if (youtubeId != "")
            {
                return "<div class=\"video-wrap\"><iframe src=\"https://www.youtube.com/embed/" + youtubeId +
                       "\" title=\"Lesson video\" allowfullscreen></iframe></div>";
            }

            // Any other link is treated as a video file (e.g. .mp4)
            return "<div class=\"video-wrap\"><video controls><source src=\"" +
                   Server.HtmlEncode(ResolveUrl(url)) + "\" type=\"video/mp4\">Your browser does not support video.</video></div>";
        }

        // Gets the video id from the common YouTube link formats. Returns "" if it is not a YouTube link.
        private string GetYouTubeId(string url)
        {
            string id = "";
            if (url.Contains("youtube.com/watch") && url.Contains("v="))
            {
                id = url.Substring(url.IndexOf("v=") + 2);          // .../watch?v=ID&...
            }
            else if (url.Contains("youtu.be/"))
            {
                id = url.Substring(url.IndexOf("youtu.be/") + 9);   // youtu.be/ID?...
            }
            else if (url.Contains("youtube.com/embed/"))
            {
                id = url.Substring(url.IndexOf("/embed/") + 7);      // youtube.com/embed/ID
            }
            else
            {
                return "";
            }

            // Cut anything after the id (extra parameters)
            int cut = id.IndexOfAny(new char[] { '&', '?', '/', '#' });
            if (cut >= 0) id = id.Substring(0, cut);

            // Keep only safe characters (letters, digits, - and _)
            foreach (char ch in id)
            {
                if (!(char.IsLetterOrDigit(ch) || ch == '-' || ch == '_')) return "";
            }
            return id;
        }
    }
}
