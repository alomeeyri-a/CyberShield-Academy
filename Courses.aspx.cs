using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CyberShieldAcademy
{
    public partial class Courses : System.Web.UI.Page
    {
        private string ConnStr
        {
            get { return ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString; }
        }

        // Public page: no login needed
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
                BindCourses();
            }
        }

        // Fill the category filter from the categories that really exist in the database
        private void BindCategories()
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlDataAdapter da = new SqlDataAdapter(
                "SELECT DISTINCT Category FROM Courses WHERE Category IS NOT NULL ORDER BY Category", con))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "Category";
                ddlCategory.DataValueField = "Category";
                ddlCategory.DataBind();
            }
            // First item = no filter
            ddlCategory.Items.Insert(0, new System.Web.UI.WebControls.ListItem("All categories", ""));
        }

        // ---------- DISPLAY with search + filter ----------
        private void BindCourses()
        {
            // LIKE searches title or description. If @Category is empty, the category filter is ignored.
            string sql =
                "SELECT CourseID, Title, Description, Category, Level, ThumbnailUrl FROM Courses " +
                "WHERE (Title LIKE @Search OR Description LIKE @Search) " +
                "AND (@Category = '' OR Category = @Category) " +
                "ORDER BY Title";

            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlDataAdapter da = new SqlDataAdapter(sql, con))
            {
                // The % signs are added in C#, the user text itself stays a parameter (safe from SQL injection)
                da.SelectCommand.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");
                da.SelectCommand.Parameters.AddWithValue("@Category", ddlCategory.SelectedValue);

                DataTable dt = new DataTable();
                da.Fill(dt);

                rptCourses.DataSource = dt;
                rptCourses.DataBind();
                lblEmpty.Visible = (dt.Rows.Count == 0);
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindCourses();
        }

        // Helper used in the Repeater: use a default image when the course has no thumbnail
        protected string Thumb(object url)
        {
            string s = Convert.ToString(url);
            return string.IsNullOrEmpty(s) ? "~/images/lessons/p1.svg" : s;
        }

        // Helper: shorten long descriptions on the card
        protected string ShortText(object text)
        {
            string s = Convert.ToString(text);
            return s.Length > 110 ? s.Substring(0, 110) + "..." : s;
        }
    }
}
