using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace LMS_ProjectTraining
{
    public partial class SignUp : System.Web.UI.Page
    {
        DBConnect dbcon = new DBConnect();
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Autogenrate();
            }
        }

        protected void btnSignup_Click(object sender, EventArgs e)
        {
            if (checkDuplicationMemberExist())
            {
                ClientScript.RegisterClientScriptBlock(
                    this.GetType(),
                    "error",
                    "swal('Error!','Member already exist with this ID and email','error');",
                    true
                );
            }
            else
            {
                createAccount();
            }
        }

        protected void createAccount()
        {
            try
            {
                cmd = new SqlCommand("sp_InsertSignup", dbcon.GetCon());
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@full_name", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@dob", txtDOB.Text.Trim());
                cmd.Parameters.AddWithValue("@contact_no", txtContactNo.Text.Trim());
                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@state", ddlState.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@city", txtCity.Text.Trim());
                cmd.Parameters.AddWithValue("@pincode", txtPIN.Text.Trim());
                cmd.Parameters.AddWithValue("@full_address", txtAddress.Text.Trim());
                cmd.Parameters.AddWithValue("@member_id", txtMemberID.Text.Trim());
                cmd.Parameters.AddWithValue("@password", txtPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@account_status", "pending");
                dbcon.OpenCon();

                if (cmd.ExecuteNonQuery() == 1)
                {
                    dbcon.CloseCon();
                    ClientScript.RegisterClientScriptBlock(
                        this.GetType(),
                        "success",
                        "swal('Success','Account created successfully','success');",
                        true
                    );
                    clrcontrol();
                    Autogenrate();
                }
                else
                {
                    dbcon.CloseCon();
                    ClientScript.RegisterClientScriptBlock(
                        this.GetType(),
                        "error",
                        "swal('Error!','Record not inserted...try again','error');",
                        true
                    );
                }
            }
            catch (Exception ex)
            {
                dbcon.CloseCon();
                ClientScript.RegisterClientScriptBlock(
                    this.GetType(),
                    "error",
                    "swal('Error!'," + "'" + ex.Message + "'" + ",'error');",
                    true
                );
            }
        }

        protected bool checkDuplicationMemberExist()
        {
            try
            {
                cmd = new SqlCommand("sp_CheckDuplicateMember", dbcon.GetCon());
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@member_id", txtMemberID.Text.Trim());
                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                dbcon.OpenCon();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dbcon.CloseCon();
                return dt.Rows.Count >= 1;
            }
            catch
            {
                dbcon.CloseCon();
                return false;
            }
        }

        public void Autogenrate()
        {
            try
            {
                cmd = new SqlCommand(
                    "SELECT MAX(member_id) AS ID FROM member_master_tbl", dbcon.GetCon());
                dbcon.OpenCon();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    string d = dr[0].ToString();
                    if (d == "")
                        txtMemberID.Text = "1001";
                    else
                    {
                        int r = Convert.ToInt32(d) + 1;
                        txtMemberID.Text = r.ToString();
                    }
                }
                dr.Close();
                dbcon.CloseCon();
            }
            catch
            {
                dbcon.CloseCon();
            }
        }

        private void clrcontrol()
        {
            txtFullName.Text = txtAddress.Text = txtCity.Text =
            txtContactNo.Text = txtDOB.Text = txtEmail.Text =
            txtPassword.Text = txtPIN.Text = String.Empty;
            ddlState.SelectedIndex = 0;
            txtFullName.Focus();
        }
    }
}