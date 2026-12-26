using System;

namespace CyberShieldAcademy
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Remove everything saved for this user and end the session
            Session.Clear();
            Session.Abandon();

            // Go back to the home page as a guest
            Response.Redirect("~/Default.aspx");
        }
    }
}