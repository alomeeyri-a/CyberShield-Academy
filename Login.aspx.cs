using System;
using System.Configuration;
using System.Data.SqlClient;

namespace CyberShieldAcademy
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // If the user is already logged in, send them to the home page
            if (!IsPostBack && Session["UserID"] != null)
            {
                Response.Redirect("~/Default.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Stop if the validators found an error
            if (!Page.IsValid) return;

            // Hash the typed password so we can compare it with the stored hash
            string hash = AuthHelper.HashPassword(txtPassword.Text);

            string connStr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;
            string sql = "SELECT UserID, Username, Role, IsActive FROM Users " +
                         "WHERE Username = @Username AND PasswordHash = @Hash";

            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                // Parameters protect against SQL injection
                cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                cmd.Parameters.AddWithValue("@Hash", hash);

                con.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        lblMessage.Text = "Invalid username or password.";
                        return;
                    }

                    // Block users that the admin has deactivated
                    if (!(bool)reader["IsActive"])
                    {
                        lblMessage.Text = "Your account has been deactivated. Please contact the admin.";
                        return;
                    }

                    // Save the logged-in user in the Session
                    Session["UserID"] = (int)reader["UserID"];
                    Session["Username"] = reader["Username"].ToString();
                    Session["Role"] = reader["Role"].ToString();
                }
            }

            // Send Admin to the dashboard, Member to the home page
            if ((string)Session["Role"] == "Admin")
                Response.Redirect("~/Admin/Dashboard.aspx");
            else
                Response.Redirect("~/Default.aspx");
        }
    }
}