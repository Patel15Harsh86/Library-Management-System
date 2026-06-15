using System;
using System.Web;
using System.Web.Security;
using System.Web.SessionState;

namespace LMS_ProjectTraining
{
    public class Global : System.Web.HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
        }

        protected void Application_Error(object sender, EventArgs e)
        {
            Exception ex = Server.GetLastError();
            Server.ClearError();

            //if (ex is System.Threading.ThreadAbortException)
            //    return;

            //if (ex != null)
            //{
            //    if (ex.InnerException != null)
            //        Response.Redirect("~/ErrorPage.aspx?ErrorMessage=" +
            //            Server.UrlEncode(ex.InnerException.Message));
            //    else
            //        Response.Redirect("~/ErrorPage.aspx?ErrorMessage=" +
            //            Server.UrlEncode(ex.Message));
            //}
        }
    }
}