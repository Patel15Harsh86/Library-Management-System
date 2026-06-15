using System;
using System.Web.UI;

namespace LMS_ProjectTraining.UserScreen
{
    public partial class User : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["role"]!=null  && Session["role"].ToString()=="user")
            {
                if (!IsPostBack)
                {
                    lblUserName.Text = "Hi," + Session["fullname"].ToString();
                }
            }
            else
            {
                Response.Redirect("default.aspx");
            }
        }

        protected void btnSignOut_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}