using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CyberShieldAcademy
{
    public partial class CourseDetails : System.Web.UI.Page
    {
        private string ConnStr
        {
            get { return ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString; }
        }

        // The course id comes from the address: CourseDetails.aspx?id=1
        private int CourseId
        {
            get
            {
                int id;
                return int.TryParse(Request.QueryString["id"], out id) ? id : 0;
            }
        }

        // Is somebody logged in? (Session["UserID"] is set by the login page)
        private bool IsLoggedIn
        {
            get { return Session["UserID"] != null; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!LoadCourse())
                {
                    // Wrong or missing id: go back to the catalog
                    Response.Redirect("~/Courses.aspx");
                    return;
                }
                BindLessons();
                UpdateEnrolButton();
            }
        }

        // ---------- DISPLAY course info ----------
        private bool LoadCourse()
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT Title, Description, Category, Level, ThumbnailUrl FROM Courses WHERE CourseID=@CourseID", con))
            {
                cmd.Parameters.AddWithValue("@CourseID", CourseId);
                con.Open();
                using (SqlDataReader r = cmd.ExecuteReader())
                {
                    if (!r.Read()) return false;

                    lblTitle.Text = Server.HtmlEncode(r["Title"].ToString());
                    lblCrumb.Text = lblTitle.Text;
                    lblDescription.Text = Server.HtmlEncode(r["Description"].ToString());
                    lblCategory.Text = Server.HtmlEncode(r["Category"].ToString());
                    lblLevel.Text = Server.HtmlEncode(r["Level"].ToString());

                    string thumb = r["ThumbnailUrl"] == DBNull.Value ? "" : r["ThumbnailUrl"].ToString();
                    imgCourse.ImageUrl = string.IsNullOrEmpty(thumb) ? "~/images/lessons/p1.svg" : thumb;
                    Page.Title = r["Title"].ToString();
                    return true;
                }
            }
        }

        // ---------- DISPLAY lessons ordered by LessonOrder ----------
        private void BindLessons()
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlDataAdapter da = new SqlDataAdapter(
                "SELECT LessonID, Title, LessonOrder, IsPreview FROM Lessons WHERE CourseID=@CourseID ORDER BY LessonOrder", con))
            {
                da.SelectCommand.Parameters.AddWithValue("@CourseID", CourseId);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptLessons.DataSource = dt;
                rptLessons.DataBind();
                lblNoLessons.Visible = (dt.Rows.Count == 0);
            }
        }

        // Check in the database if this user already has an Enrollment row for this course
        private bool IsAlreadyEnrolled()
        {
            if (!IsLoggedIn) return false;

            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT COUNT(*) FROM Enrollments WHERE UserID=@UserID AND CourseID=@CourseID", con))
            {
                cmd.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["UserID"]));
                cmd.Parameters.AddWithValue("@CourseID", CourseId);
                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar()) > 0;
            }
        }

        // Show the Enrol button, or the "You are enrolled" label
        private void UpdateEnrolButton()
        {
            bool enrolled = IsAlreadyEnrolled();
            btnEnrol.Visible = !enrolled;
            lblEnrolled.Visible = enrolled;
        }

        // ---------- INSERT enrolment ----------
        protected void btnEnrol_Click(object sender, EventArgs e)
        {
            // Guests must log in first
            if (!IsLoggedIn)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            // Check first so nobody enrols twice
            if (IsAlreadyEnrolled())
            {
                ShowMessage("You are already enrolled in this course.", false);
                UpdateEnrolButton();
                return;
            }

            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand(
                "INSERT INTO Enrollments (UserID, CourseID, EnrollDate) VALUES (@UserID, @CourseID, GETDATE())", con))
            {
                cmd.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["UserID"]));
                cmd.Parameters.AddWithValue("@CourseID", CourseId);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            ShowMessage("You are now enrolled. Start with the first lesson below!", true);
            UpdateEnrolButton();
        }

        private void ShowMessage(string text, bool success)
        {
            lblMessage.Text = text;
            lblMessage.CssClass = success ? "alert alert-success d-block" : "alert alert-warning d-block";
            lblMessage.Visible = true;
        }
    }
}
