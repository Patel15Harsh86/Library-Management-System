using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LMS_ProjectTraining.UserScreen
{
    public partial class uReport : System.Web.UI.Page
    {
        DBConnect dbcon = new DBConnect();
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null || Session["username"].ToString() == "")
            {
                Response.Redirect("~/signout.aspx");
            }
            else
            {
                if (!this.IsPostBack)
                {
                    BindGridData();
                }
            }
        }

        private void BindGridData()
        {
            cmd = new SqlCommand("sp_GetUserIssueBookDetails", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@mid", Session["mid"].ToString());
            GridView1.DataSource = dbcon.Load_Data(cmd);
            GridView1.DataBind();

            // ADD THESE 3 LINES        
            if (GridView1.Rows.Count > 0)
            {
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                try
                {
                    string dueDateText = e.Row.Cells[5].Text;
                    if (!string.IsNullOrEmpty(dueDateText) && dueDateText != "&nbsp;")
                    {
                        DateTime dueDate = Convert.ToDateTime(dueDateText);
                        if (DateTime.Today > dueDate)
                        {
                            e.Row.BackColor = System.Drawing.Color.PaleVioletRed;
                            e.Row.ForeColor = System.Drawing.Color.White;
                        }
                    }
                }
                catch { }
            }
        }
    }
}