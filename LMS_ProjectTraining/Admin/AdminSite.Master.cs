using System;

namespace LMS_ProjectTraining.Admin
{
    public partial class AdminSite : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["Adminrole"] != null && Session["Adminrole"].ToString() == "Admin")
                {
                    if (!IsPostBack)
                    {
                        lblUserName.Text = "Hi, " + Session["Adminusername"].ToString();
                    }
                }
                else
                {
                    Response.Redirect("~/login.aspx");
                }
            }
            catch
            {
                Response.Redirect("~/login.aspx");
            }
        }

        protected void btnSignOut_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/login.aspx");
        }
    }
}