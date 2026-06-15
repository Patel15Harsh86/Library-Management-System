using LMS_ProjectTraining.Admin;
using System;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LMS_ProjectTraining.UserScreen
{
    public partial class userprofile : System.Web.UI.Page
    {
        DBConnect dbcon = new DBConnect();
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null || Session["username"].ToString() == "")
            {
                Response.Write("<script>alert('Session Expired Login Again');</script>");
                Response.Redirect("~/signout.aspx");
            }
            else
            {
                SearchMember();       // ✅ always run, every load
                if (!this.IsPostBack)
                    BindGridData();
            }
        }

        private void SearchMember()
        {
            try
            {
                string mid = Session["mid"] != null ? Session["mid"].ToString() : "NULL";

                // DEBUG - remove after fix
                Response.Write("<script>console.log('MID = " + mid + "');</script>");

                cmd = new SqlCommand("sp_getMemberProfileByID", dbcon.GetCon());
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Clear();
                cmd.Parameters.AddWithValue("@member_id", mid);
                DataTable dt2 = dbcon.Load_Data(cmd);

                // DEBUG - remove after fix
                Response.Write("<script>console.log('ROWS = " + dt2.Rows.Count + "');</script>");

                if (dt2.Rows.Count >= 1)
                {
                    string status = dt2.Rows[0]["account_status"].ToString().Trim();
                    string statusLower = status.ToLower();

                    lblStatus.Text = status;

                    if (statusLower == "active")
                        lblStatus.Attributes["style"] = "background-color:#28a745; color:white; padding:3px 10px; border-radius:20px; font-size:13px;";
                    else if (statusLower == "pending")
                        lblStatus.Attributes["style"] = "background-color:#ffc107; color:black; padding:3px 10px; border-radius:20px; font-size:13px;";
                    else if (statusLower == "deactive" || statusLower == "inactive")
                        lblStatus.Attributes["style"] = "background-color:#dc3545; color:white; padding:3px 10px; border-radius:20px; font-size:13px;";
                    else
                        lblStatus.Attributes["style"] = "background-color:#6c757d; color:white; padding:3px 10px; border-radius:20px; font-size:13px;";
                    if (!IsPostBack)
                    {
                        txtFullName.Text = dt2.Rows[0]["full_name"].ToString();
                        txtDOB.Text = Convert.ToDateTime(dt2.Rows[0]["dob"]).ToString("yyyy-MM-dd");
                        txtContact.Text = dt2.Rows[0]["contact_no"].ToString();
                        txtEmail.Text = dt2.Rows[0]["email"].ToString();
                        ddlState.SelectedValue = dt2.Rows[0]["state"].ToString();
                        txtCity.Text = dt2.Rows[0]["city"].ToString().Trim();
                        txtPincode.Text = dt2.Rows[0]["pincode"].ToString();
                        txtFullAddress.Text = dt2.Rows[0]["full_address"].ToString();
                        txtUserID.Text = dt2.Rows[0]["member_id"].ToString();
                        txtOldPassword.Text = dt2.Rows[0]["password"].ToString();
                        Session["pwd"] = dt2.Rows[0]["password"].ToString();
                    }
                }
                else
                {
                    lblStatus.Text = "NOT FOUND";
                }
            }
            catch (Exception ex)
            {
                lblStatus.Text = "ERR: " + ex.Message;
            }
        }
        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                try
                {
                    DataRowView drv = (DataRowView)e.Row.DataItem;
                    string dueDateText = drv["due_date"].ToString();

                    if (!string.IsNullOrEmpty(dueDateText))
                    {
                        DateTime dueDate = Convert.ToDateTime(dueDateText);
                        if (DateTime.Today > dueDate)
                        {
                            // ✅ inline style bypasses any CSS conflict
                            e.Row.Attributes["style"] = "background-color:#ff6b6b !important; color:white !important;";
                        }
                    }
                }
                catch { }
            }
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (Session["username"] == null || Session["username"].ToString() == "")
            {
                Response.Write("<script>alert('Session Expired Login Again');</script>");
                Response.Redirect("~/signout.aspx");
            }
            else
            {
                if (checkvalidation())
                    UpdateUserProfile();
                else
                    Response.Write("<script>alert('Validation error, try again!');</script>");
            }
        }

        private void UpdateUserProfile()
        {
            cmd = new SqlCommand("sp_UpdateMember_Profile", dbcon.GetCon());
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@full_name", txtFullName.Text);
            cmd.Parameters.AddWithValue("@dob", txtDOB.Text);
            cmd.Parameters.AddWithValue("@contact_no", txtContact.Text);
            cmd.Parameters.AddWithValue("@email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@state", ddlState.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@city", txtCity.Text);
            cmd.Parameters.AddWithValue("@pincode", txtPincode.Text);
            cmd.Parameters.AddWithValue("@full_address", txtFullAddress.Text);
            cmd.Parameters.AddWithValue("@member_id", Session["mid"].ToString());
            cmd.Parameters.AddWithValue("@password",
                txtNewPassword.Text != string.Empty ? txtNewPassword.Text : Session["pwd"].ToString());

            if (dbcon.InsertUpdateData(cmd))
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Success','Profile updated successfully','success')", true);
            }
            else
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Error','Error updating profile, try again','error')", true);
            }
            dbcon.CloseCon();
        }

        private bool checkvalidation()
        {
            return txtFullName.Text != string.Empty &&
                   txtEmail.Text != string.Empty &&
                   txtDOB.Text != string.Empty;
        }

        private void BindGridData()
        {
            cmd = new SqlCommand("sp_GetUserIssueBookDetails", dbcon.GetCon());
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@mid", Session["mid"].ToString());
            GridView1.DataSource = dbcon.Load_Data(cmd);
            GridView1.DataBind();
        }

    }
}