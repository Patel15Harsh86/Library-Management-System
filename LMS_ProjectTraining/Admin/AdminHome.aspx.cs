using System;
using System.Data;
using System.Data.SqlClient;  // ✅ fixes SqlCommand error
using System.Web.UI;

namespace LMS_ProjectTraining.Admin
{
    public partial class AdminHome : System.Web.UI.Page
    {
        DBConnect dbcon = new DBConnect();
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Adminrole"] == null)
                Response.Redirect("~/login.aspx");

            if (!IsPostBack)
                LoadStats();
        }

        private void LoadStats()
        {
            try
            {
                // Total Books
                cmd = new SqlCommand("SELECT COUNT(*) FROM book_master_tbl", dbcon.GetCon());
                lblTotalBooks.Text = dbcon.Load_Data(cmd).Rows[0][0].ToString();
                dbcon.CloseCon();

                // Total Members
                cmd = new SqlCommand("SELECT COUNT(*) FROM member_master_tbl", dbcon.GetCon());
                lblTotalMembers.Text = dbcon.Load_Data(cmd).Rows[0][0].ToString();
                lblActivityMembers.Text = lblTotalMembers.Text;
                dbcon.CloseCon();

                // Issued Books
                cmd = new SqlCommand("SELECT COUNT(*) FROM book_issue_tbl WHERE return_status = 'No'", dbcon.GetCon());
                lblIssuedBooks.Text = dbcon.Load_Data(cmd).Rows[0][0].ToString();
                lblActivityIssued.Text = lblIssuedBooks.Text;
                dbcon.CloseCon();

                // Fines This Month
                cmd = new SqlCommand("SELECT ISNULL(SUM(FineAmount),0) FROM BookFineRecord WHERE MONTH(FinePaymentDate) = MONTH(GETDATE()) AND YEAR(FinePaymentDate) = YEAR(GETDATE())", dbcon.GetCon());
                lblFines.Text = dbcon.Load_Data(cmd).Rows[0][0].ToString();
                lblActivityFines.Text = lblFines.Text;
                dbcon.CloseCon();
            }
            catch { }
        }
    }
}