using System;
using System.Configuration;
using System.Data.SqlClient;

namespace CyberShieldAcademy
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Load courses only the first time the page opens
            if (!IsPostBack)
            {
                LoadCourses();
            }
        }

        // Read the first 3 courses from the database and show them in the Repeater
        private void LoadCourses()
        {
            string connStr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;
            string sql = "SELECT TOP 3 CourseID, Title, Description, Category, ThumbnailUrl FROM Courses ORDER BY CourseID";

            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                con.Open();
                rptCourses.DataSource = cmd.ExecuteReader();
                rptCourses.DataBind();
            }
        }

        // Return the course image URL, or a default image if the course has none
        protected string GetThumbnail(object thumbnailUrl)
        {
            string url = (thumbnailUrl == null || thumbnailUrl == DBNull.Value) ? "" : thumbnailUrl.ToString();

            if (string.IsNullOrWhiteSpace(url))
            {
                url = "~/uploads/courses/phishing.svg";
            }

            return ResolveUrl(url);
        }
    }
}