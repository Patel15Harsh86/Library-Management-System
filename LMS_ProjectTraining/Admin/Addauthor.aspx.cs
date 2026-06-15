using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;

namespace LMS_ProjectTraining.Admin
{
    public partial class Addauthor : System.Web.UI.Page
    {
        DBConnect dbcon = new DBConnect();
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Autogenrate();
                BindRepeater();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtID.Text.Trim() == "" || txtAuthorName.Text.Trim() == "")
                {
                    ShowAlert("warning", "Validation Error", "Please fill all fields!");
                    return;
                }

                cmd = new SqlCommand("sp_InsertAuthor", dbcon.GetCon());
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@id", txtID.Text.Trim());
                cmd.Parameters.AddWithValue("@name", txtAuthorName.Text.Trim());

                dbcon.OpenCon();
                int result = cmd.ExecuteNonQuery();
                dbcon.CloseCon();

                if (result == 1)
                {
                    clrcontrol();
                    ShowAlert("success", "Success!", "Author saved successfully!");
                    Autogenrate();
                    BindRepeater();
                }
                else
                {
                    ShowAlert("error", "Failed!", "Error! Record not inserted.");
                }
            }
            catch (Exception ex)
            {
                dbcon.CloseCon();
                ShowAlert("error", "Error!", ex.Message.Replace("'", "\\'"));
            }
        }

        protected void clrcontrol()
        {
            txtAuthorName.Text = String.Empty;
            txtID.Text = String.Empty;
            txtID.Focus();
        }

        public void Autogenrate()
        {
            int r;
            SqlCommand cmd = new SqlCommand("select max(author_id) as ID from author_master_tbl", dbcon.GetCon());
            dbcon.OpenCon();
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                string d = dr[0].ToString();
                if (d == "")
                {
                    txtID.Text = "101";
                }
                else
                {
                    r = Convert.ToInt32(dr[0].ToString());
                    r = r + 1;
                    txtID.Text = r.ToString();
                }
                txtID.ReadOnly = true;
                txtID.BackColor = System.Drawing.Color.Red;
            }
            dbcon.CloseCon();
        }

        private void ShowAlert(string type, string title, string message)
        {
            string script = $"swal('{title}', '{message}', '{type}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "SweetAlert", script, true);
        }

        protected void Repeater1_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "edit")
            {
                string[] commandArgs = e.CommandArgument.ToString().Split(new char[] { '&' });
                string id = commandArgs[0];
                SearchDataforUpdate(Convert.ToInt32(id));
            }
            else if (e.CommandName == "delete")
            {
                try
                {
                    string[] commandArgs = e.CommandArgument.ToString().Split(new char[] { '&' });
                    string id = commandArgs[0];

                    cmd = new SqlCommand("sp_DeleteAuthor", dbcon.GetCon());
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Clear();
                    cmd.Parameters.AddWithValue("@ID", Convert.ToInt32(id));

                    dbcon.OpenCon();
                    int result = cmd.ExecuteNonQuery();
                    dbcon.CloseCon();

                    if (result == 1)
                    {
                        clrcontrol();
                        ShowAlert("success", "Success!", "Record deleted successfully!");
                        Autogenrate();
                        BindRepeater();
                        btnAdd.Visible = true;
                        btnupdate.Visible = false;
                        btncancel.Visible = false;
                    }
                    else
                    {
                        ShowAlert("error", "Failed!", "Error! Record not deleted.");
                    }
                }
                catch (Exception ex)
                {
                    dbcon.CloseCon();
                    ShowAlert("error", "Error!", ex.Message.Replace("'", "\\'"));
                }
            }
        }

        private void SearchDataforUpdate(int idd)
        {
            cmd = new SqlCommand("spGetAuthorByID", dbcon.GetCon());
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@ID", idd);
            dbcon.OpenCon();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            DataSet ds = new DataSet();
            da.Fill(ds, "dt");
            dbcon.CloseCon();

            if (ds.Tables[0].Rows.Count > 0)
            {
                Session["AuthorID"] = ds.Tables[0].Rows[0]["author_id"].ToString();
                txtID.Text = ds.Tables[0].Rows[0]["author_id"].ToString();
                txtAuthorName.Text = ds.Tables[0].Rows[0]["author_name"].ToString();
                btnAdd.Visible = false;
                btnupdate.Visible = true;
                btncancel.Visible = true;
            }
            else
            {
                ClientScript.RegisterClientScriptBlock(
                    this.GetType(),
                    "error",
                    "swal('Error!','No Record Found...try again','error');",
                    true
                );
            }
        }

        protected void BindRepeater()
        {
            cmd = new SqlCommand("spGetAuthor", dbcon.GetCon());
            cmd.CommandType = CommandType.StoredProcedure;
            DataTable dt = new DataTable();
            dbcon.OpenCon();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

        protected void btnupdate_Click(object sender, EventArgs e)

        {
            cmd = new SqlCommand("sp_UpdateAuthor", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@id", txtID.Text);
            cmd.Parameters.AddWithValue("@name", txtAuthorName.Text);
            dbcon.OpenCon();
            if (cmd.ExecuteNonQuery() == 1)
            {
                dbcon.CloseCon();
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert", "swal('Success','Updated successfully','success')", true);
                clrcontrol();
                BindRepeater();
                Autogenrate();
                btnAdd.Visible = true;
                btnupdate.Visible = false;
                btncancel.Visible = false;
            }
            else
            {
                dbcon.CloseCon();
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert", "swal('Error','Error! record not updated ...try again','error')", true);
            }
        }


        protected void btncancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminHome.aspx");
            clrcontrol();
            btnAdd.Visible = true;
            btnupdate.Visible = false;
            btncancel.Visible = false;
            Autogenrate();
        }
    }
}