using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace CyberShieldAcademy
{
    public partial class Register : System.Web.UI.Page
    {
        // Connection string from Web.config
        private string ConnStr
        {
            get { return ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // A logged-in user does not need to register again
            if (!IsPostBack && Session["UserID"] != null)
            {
                Response.Redirect("~/Default.aspx");
            }
        }

        // CustomValidator: check the username is not already used
        protected void cvUsername_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !RecordExists("SELECT COUNT(*) FROM Users WHERE Username = @Value", args.Value.Trim());
        }

        // CustomValidator: check the email is not already used
        protected void cvEmail_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !RecordExists("SELECT COUNT(*) FROM Users WHERE Email = @Value", args.Value.Trim());
        }

        // Returns true if the query finds at least one matching row
        private bool RecordExists(string sql, string value)
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@Value", value);
                con.Open();
                return (int)cmd.ExecuteScalar() > 0;
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Stop if any validator (including the database checks) failed
            if (!Page.IsValid) return;

            string sql = "INSERT INTO Users (FullName, Username, Email, PasswordHash, Role) " +
                         "VALUES (@FullName, @Username, @Email, @Hash, 'Member')";

            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                // Parameters protect against SQL injection
                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                // Store only the hash, never the real password
                cmd.Parameters.AddWithValue("@Hash", AuthHelper.HashPassword(txtPassword.Text));

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Hide the form and show the success message
            pnlForm.Visible = false;
            pnlSuccess.Visible = true;
        }
    }
}