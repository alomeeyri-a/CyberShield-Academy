using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace CyberShieldAcademy
{
    // Public page: everyone can see published quizzes; only logged-in users can start one
    public partial class Quizzes : System.Web.UI.Page
    {
        private readonly string connStr =
            ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;

        // True when someone is logged in (used in the .aspx to show the right button)
        protected bool IsLoggedIn
        {
            get { return Session["UserID"] != null; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // No login check here: guests are allowed to browse
            pnlGuestNote.Visible = !IsLoggedIn;

            if (!IsPostBack)
            {
                LoadCourses();
                LoadQuizzes();
            }
        }

        // Fill the course filter dropdown
        private void LoadCourses()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT CourseID, Title FROM Courses ORDER BY CourseID", con);
                con.Open();
                ddlCourse.DataSource = cmd.ExecuteReader();
                ddlCourse.DataTextField = "Title";
                ddlCourse.DataValueField = "CourseID";
                ddlCourse.DataBind();
            }
            ddlCourse.Items.Insert(0, new ListItem("All courses", "0"));
        }

        // DISPLAY: only published quizzes that have at least one question
        private void LoadQuizzes()
        {
            string sql = @"SELECT q.QuizID, q.Title, q.Description, q.PassMark, q.TimeLimitMin,
                                  c.Title AS CourseTitle,
                                  (SELECT COUNT(*) FROM Questions WHERE QuizID = q.QuizID) AS QuestionCount
                           FROM Quizzes q
                           INNER JOIN Courses c ON q.CourseID = c.CourseID
                           WHERE q.IsPublished = 1
                             AND (@CourseID = 0 OR q.CourseID = @CourseID)
                             AND EXISTS (SELECT 1 FROM Questions WHERE QuizID = q.QuizID)
                           ORDER BY c.CourseID, q.Title";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                // 0 = all courses, otherwise filter by the chosen course
                da.SelectCommand.Parameters.AddWithValue("@CourseID", int.Parse(ddlCourse.SelectedValue));

                DataTable dt = new DataTable();
                da.Fill(dt);

                rptQuizzes.DataSource = dt;
                rptQuizzes.DataBind();

                // Show the "no quizzes" message when the result is empty
                pnlEmpty.Visible = dt.Rows.Count == 0;
            }
        }

        // Reload the cards when the course filter changes
        protected void ddlCourse_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadQuizzes();
        }
    }
}