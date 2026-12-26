using System;
using System.Web.UI;

namespace CyberShieldAcademy
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if someone is logged in and what their role is
            bool loggedIn = Session["UserID"] != null;
            string role = Session["Role"] as string;

            // Show or hide menu links depending on the user
            phGuest.Visible = !loggedIn;                        // Login / Register
            phMember.Visible = loggedIn;                        // My Courses / My Results
            phUser.Visible = loggedIn;                          // Name / Profile / Logout
            phAdmin.Visible = loggedIn && role == "Admin";      // Admin menu

            if (loggedIn)
            {
                lblUser.Text = "Hi, " + Session["Username"];
            }
        }
    }
}