using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace CyberShieldAcademy
{
    // Public page: anyone (guest or member) can send feedback (INSERT into Feedback)
    public partial class Contact : System.Web.UI.Page
    {
        private readonly string connStr =
            ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // No login check: guests can also send feedback.
            // If a user is logged in, fill in their name and email to save typing.
            if (!IsPostBack && Session["UserID"] != null)
            {
                FillUserDetails((int)Session["UserID"]);
            }
        }

        private void FillUserDetails(int userId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT FullName, Email FROM Users WHERE UserID = @UserID", con);
                cmd.Parameters.AddWithValue("@UserID", userId);
                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        txtName.Text = dr["FullName"].ToString();
                        txtEmail.Text = dr["Email"].ToString();
                    }
                }
            }
        }

        // CustomValidator: message length between 10 and 1000 characters
        protected void cvMessage_ServerValidate(object source, ServerValidateEventArgs args)
        {
            int length = args.Value.Trim().Length;
            args.IsValid = length >= 10 && length <= 1000;
        }

        // INSERT the feedback with status "New"
        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand(
                    @"INSERT INTO Feedback (Name, Email, Subject, Message, SubmittedDate, Status)
                      VALUES (@Name, @Email, @Subject, @Message, GETDATE(), 'New')", con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Subject", txtSubject.Text.Trim());
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());
                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Hide the form and show the thank-you message
            pnlForm.Visible = false;
            pnlSuccess.Visible = true;
            btnAnother.Visible = true;
        }

        // Show an empty form again
        protected void btnAnother_Click(object sender, EventArgs e)
        {
            txtSubject.Text = "";
            txtMessage.Text = "";
            pnlForm.Visible = true;
            pnlSuccess.Visible = false;
            btnAnother.Visible = false;
        }
    }
}