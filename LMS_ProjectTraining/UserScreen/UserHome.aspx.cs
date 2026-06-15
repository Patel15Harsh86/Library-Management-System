using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace LMS_ProjectTraining.UserScreen
{
    public partial class UserHome : System.Web.UI.Page
    {
        DBConnect dbcon = new DBConnect();
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
                Response.Redirect("~/login.aspx");

            if (!IsPostBack)
            {
                LoadUserInfo();
                LoadUserStats();
            }
        }

        private void LoadUserInfo()
        {
            try
            {
                cmd = new SqlCommand("sp_getMemberProfileByID", dbcon.GetCon());
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Clear();
                cmd.Parameters.AddWithValue("@member_id", Session["mid"].ToString());
                DataTable dt = dbcon.Load_Data(cmd);

                if (dt.Rows.Count >= 1)
                {
                    // ✅ Show full_name not email
                    lblUsername.Text = dt.Rows[0]["full_name"].ToString();
                    lblMemberID.Text = dt.Rows[0]["member_id"].ToString();
                    lblFullName.Text = dt.Rows[0]["full_name"].ToString();
                    lblEmail.Text = dt.Rows[0]["email"].ToString();
                    lblCity.Text = dt.Rows[0]["city"].ToString();
                    lblMemberSince.Text = Convert.ToDateTime(dt.Rows[0]["dob"]).ToString("MMM yyyy");

                    string status = dt.Rows[0]["account_status"].ToString().Trim();
                    lblAccStatus.Text = status;

                    if (status.ToLower() == "active")
                        lblAccStatus.Attributes["style"] = "background:#28a745; color:white; padding:2px 8px; border-radius:20px; font-size:11px;";
                    else if (status.ToLower() == "pending")
                        lblAccStatus.Attributes["style"] = "background:#ffc107; color:black; padding:2px 8px; border-radius:20px; font-size:11px;";
                    else
                        lblAccStatus.Attributes["style"] = "background:#dc3545; color:white; padding:2px 8px; border-radius:20px; font-size:11px;";
                }
                dbcon.CloseCon();
            }
            catch { }
        }

        private void LoadUserStats()
        {
            try
            {
                string mid = Session["mid"].ToString();

                // ✅ Issued books — NO return_status column, just count all
                cmd = new SqlCommand(
                    "SELECT COUNT(*) FROM book_issue_tbl WHERE member_id=@mid",
                    dbcon.GetCon());
                cmd.Parameters.AddWithValue("@mid", mid);
                string issued = dbcon.Load_Data(cmd).Rows[0][0].ToString();
                lblIssuedCount.Text = issued;
                lblStatIssued.Text = issued;
                dbcon.CloseCon();

                // ✅ Overdue — due_date passed
                cmd = new SqlCommand(
                    "SELECT COUNT(*) FROM book_issue_tbl WHERE member_id=@mid AND due_date < GETDATE()",
                    dbcon.GetCon());
                cmd.Parameters.AddWithValue("@mid", mid);
                string overdue = dbcon.Load_Data(cmd).Rows[0][0].ToString();
                lblOverdueCount.Text = overdue;
                lblStatOverdue.Text = overdue;
                dbcon.CloseCon();

                // ✅ Fine paid — BookFineRecord
                cmd = new SqlCommand(
                    "SELECT ISNULL(SUM(FineAmount),0) FROM BookFineRecord WHERE member_id=@mid",
                    dbcon.GetCon());
                cmd.Parameters.AddWithValue("@mid", mid);
                string fine = dbcon.Load_Data(cmd).Rows[0][0].ToString();
                lblFineAmount.Text = fine;
                lblStatFine.Text = fine;
                dbcon.CloseCon();
            }
            catch { }
        }
    }
}