using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace LMS_ProjectTraining
{
    public partial class WebForm1 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("sp_UserLogin", dbcon.GetCon());
            dbcon.OpenCon();
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@member_id", txtMemberID.Text.Trim());
            cmd.Parameters.AddWithValue("@password", txtPassword.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.HasRows)
            {
                while (dr.Read())
                {
                    Session["role"] = "user";
                    Session["fullname"] = dr.GetValue(0).ToString();
                    Session["username"] = dr.GetValue(1).ToString();
                    Session["status"] = dr.GetValue(3).ToString();
                    Session["mid"] = txtMemberID.Text;
                }
                dr.Close();
                dbcon.CloseCon();
                Response.Redirect("~/UserScreen/UserHome.aspx");
            }
            else
            {
                dr.Close();
                dbcon.CloseCon();
                ClientScript.RegisterClientScriptBlock(
                    this.GetType(),
                    "error",
                    "swal('Error!','Invalid credentials....try again','error');",
                    true
                );
            }
        }

        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("sp_AdminLogin", dbcon.GetCon());
            dbcon.OpenCon();
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@username", txtAdminID.Text.Trim());
            cmd.Parameters.AddWithValue("@password", txtAdminPass.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.HasRows)
            {
                while (dr.Read())
                {
                    Session["Adminrole"] = "Admin";
                    Session["Adminusername"] = dr.GetValue(0).ToString();
                    Session["Adminfullname"] = dr.GetValue(2).ToString();
                }
                dr.Close();
                dbcon.CloseCon();
                Response.Redirect("~/Admin/AdminHome.aspx");
            }
            else
            {
                dr.Close();
                dbcon.CloseCon();
                ClientScript.RegisterClientScriptBlock(
                    this.GetType(),
                    "error",
                    "swal('Error!','Invalid credentials...try again','error');",
                    true
                );
            }
        }
    }
}