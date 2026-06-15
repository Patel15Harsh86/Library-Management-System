using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace LMS_ProjectTraining.Admin
{
    public partial class Add_publisher : System.Web.UI.Page
    {
        SqlCommand cmd;
        DBConnect dbcon = new DBConnect();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Autogenrate();
                Bindrecord();
                btnAdd.Visible = true;
                btnupdate.Visible = false;
                btnCancel.Visible = true;
            }
        }

        public void Autogenrate()
        {
            cmd = new SqlCommand("select max(publisher_id)as ID from publisher_master_tbl", dbcon.GetCon());
            dbcon.OpenCon();
            object result = cmd.ExecuteScalar();
            dbcon.CloseCon();

            if (result == DBNull.Value || result == null)
                txtpublisherID.Text = "501";
            else
            {
                int r = Convert.ToInt32(result) + 1;
                txtpublisherID.Text = r.ToString();
            }
            txtpublisherID.ReadOnly = true;
        }

        protected void Bindrecord()
        {
            cmd = new SqlCommand("sp_getPublisher", dbcon.GetCon());
            cmd.CommandType = CommandType.StoredProcedure;
            DataTable dt = new DataTable();
            dbcon.OpenCon();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
            dbcon.CloseCon();
            RptPublisher.DataSource = dt;
            RptPublisher.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (IsValid)
            {
                insertpublisher();
            }
            else
            {
                ShowAlert("error", "Error", "Validation Error!");
            }
        }

        protected void insertpublisher()
        {
            cmd = new SqlCommand("sp_InsertPublisher", dbcon.GetCon());
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@id", txtpublisherID.Text);
            cmd.Parameters.AddWithValue("@name", txtpublisherName.Text);
            dbcon.OpenCon();
            if (cmd.ExecuteNonQuery() == 1)
            {
                dbcon.CloseCon();
                ShowAlert("success", "Success", "Saved successfully");
                clrcontrol();
                Bindrecord();
                Autogenrate();
            }
            else
            {
                dbcon.CloseCon();
                ShowAlert("error", "Error", "Error! record not inserted...try again");
            }
        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            cmd = new SqlCommand("sp_UpdatePublisher", dbcon.GetCon());
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@id", txtpublisherID.Text);
            cmd.Parameters.AddWithValue("@name", txtpublisherName.Text);
            dbcon.OpenCon();
            if (cmd.ExecuteNonQuery() == 1)
            {
                dbcon.CloseCon();
                ShowAlert("success", "Success", "Updated successfully");
                clrcontrol();
                Bindrecord();
                Autogenrate();
                btnAdd.Visible = true;
                btnupdate.Visible = false;
                btnCancel.Visible = false;
            }
            else
            {
                dbcon.CloseCon();
                ShowAlert("error", "Error", "Error! record not updated...try again");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            clrcontrol();
            lblMessage.Text = "";
            btnAdd.Visible = true;
            btnupdate.Visible = false;
            Autogenrate();
        }

        private void clrcontrol()
        {
            txtpublisherName.Text = String.Empty;
            txtpublisherID.Text = String.Empty;
        }

        private void ShowAlert(string type, string title, string message)
        {
            ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                string.Format("swal('{0}','{1}','{2}')", title, message, type), true);
        }

        protected void SearchRecordBy_ID(string id)
        {
            cmd = new SqlCommand("sp_getPublisherByID", dbcon.GetCon());
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@id", id);
            dbcon.OpenCon();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds, "dt");
            dbcon.CloseCon();
            if (ds.Tables[0].Rows.Count > 0)
            {
                txtpublisherID.Text = ds.Tables[0].Rows[0]["publisher_id"].ToString();
                txtpublisherName.Text = ds.Tables[0].Rows[0]["publisher_name"].ToString();
                btnAdd.Visible = false;
                btnupdate.Visible = true;
                btnCancel.Visible = true;
            }
            else
            {
                ShowAlert("error", "Error", "Error! No Record Found...try again");
            }
        }

        protected void RptPublisher_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "edit")
            {
                string[] commandArgs = e.CommandArgument.ToString().Split(new char[] { '&' });
                string id = commandArgs[0];
                SearchRecordBy_ID(id);
            }

            if (e.CommandName == "delete")
            {
                try
                {
                    string[] commandArgs = e.CommandArgument.ToString().Split(new char[] { '&' });
                    string id = commandArgs[0];

                    cmd = new SqlCommand("sp_DeletePublisherByID", dbcon.GetCon());
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Clear();
                    cmd.Parameters.AddWithValue("@id", id);
                    dbcon.OpenCon();
                    int result = cmd.ExecuteNonQuery();
                    dbcon.CloseCon();

                    if (result == 1)
                    {
                        clrcontrol();
                        ShowAlert("success", "Success", "Record deleted successfully");
                        Autogenrate();
                        Bindrecord();
                        btnAdd.Visible = true;
                        btnupdate.Visible = false;
                        btnCancel.Visible = false;
                    }
                    else
                    {
                        ShowAlert("error", "Failed", "Error! Record not deleted.");
                    }
                }
                catch (Exception ex)
                {
                    dbcon.CloseCon();
                    ShowAlert("error", "Error", ex.Message.Replace("'", "\\'"));
                }
            }
        }
    }
}