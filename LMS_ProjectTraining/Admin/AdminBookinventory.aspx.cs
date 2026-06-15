using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LMS_ProjectTraining.Admin
{
    public partial class AdminBookinventory : System.Web.UI.Page
    {
        DBConnect dbcon = new DBConnect();
        SqlCommand cmd;
        static int actual_stock, current_stock, issued_books;
        static string filepath;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!this.IsPostBack)
            {
                Autogenrate();
                Bind_Author_Publisher();
                BindGridData();
            }
        }

        private void Bind_Author_Publisher()
        {
            cmd = new SqlCommand("spGetAuthor", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            ddlAuthor.DataSource = dbcon.Load_Data(cmd);
            ddlAuthor.DataValueField = "author_name";
            ddlAuthor.DataBind();
            ddlAuthor.Items.Insert(0, new ListItem("-- Select --"));

            cmd = new SqlCommand("sp_getPublisher", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            ddlPublisherName.DataSource = dbcon.Load_Data(cmd);
            ddlPublisherName.DataValueField = "publisher_name";
            ddlPublisherName.DataBind();
            ddlPublisherName.Items.Insert(0, new ListItem("-- Select --"));
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (checkDuplicateBook())
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Error','Error! Book Already Exists','error');", true);
            }
            else
            {
                AddBooks();
                BindGridData(); ;
            }
        }

        private bool checkDuplicateBook()
        {
            cmd = new SqlCommand("spgetBookBYID", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.Clear();
            // FIX 1: was "txtBookID.Text" (string literal) — must use the actual control value
            cmd.Parameters.AddWithValue("@book_id", txtBookID.Text);
            DataTable dt2 = dbcon.Load_Data(cmd);
            return dt2.Rows.Count >= 1;
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (checkDuplicateBook())
                UpdateBooks();
            else
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert", "swal('Error','Invalid Book ID','error')", true);
        
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (checkDuplicateBook())
                DeleteBooks();
            else
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert", "swal('Error','Invalid Book ID','error')", true);
        
        }

        protected void btnGo_Click(object sender, EventArgs e)
        {
            SearchBooks();
        }

        private void AddBooks()
        {
            string genres = "";
            foreach (int i in ListBoxGenre.GetSelectedIndices())
            {
                genres = genres + ListBoxGenre.Items[i] + ",";
            }
            if (genres.Length > 0)
                genres = genres.Remove(genres.Length - 1);

            string filepath = "~/book_img/book2.png";
            if (FileUpload1.HasFile)
            {
                string filename = Path.GetFileName(FileUpload1.PostedFile.FileName);
                FileUpload1.SaveAs(Server.MapPath("~/book_img/" + filename));
                filepath = "~/book_img/" + filename;
            }

            cmd = new SqlCommand("sp_Insert_Up_Del_BookInventory", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            AddParameter();
            // FIX 2: was "Update" — must be "Insert" for the Add operation
            cmd.Parameters.AddWithValue("@StatementType", "Insert");
            cmd.Parameters.AddWithValue("@genre", genres);
            // FIX 3: @book_img_link was added TWICE — removed the duplicate
            cmd.Parameters.AddWithValue("@book_img_link", filepath);

            if (dbcon.InsertUpdateData(cmd))
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Success','Books Added Successfully','success')", true);
            }
            else
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Error','Error! Record not Inserted ...try again','error')", true);
            }
            ClearControl();
            Autogenrate();
        }

        private void UpdateBooks()
        {
            int A_stock = Convert.ToInt32(txtActualStock.Text.Trim());
            int C_stock = Convert.ToInt32(txtCurrentStock.Text.Trim());
            if (actual_stock == A_stock)
            {

            }
            else
            {
                if (A_stock < actual_stock)
                {
                    ClientScript.RegisterClientScriptBlock(this.GetType(), "alert", "swal('Error','Error! Actual stock value cannot be less than the issued books','error')", true);
                    return;
                }
                else
                {
                    current_stock = actual_stock - issued_books;
                    txtCurrentStock.Text = C_stock + "";
                }
            }
                string genres = "";
            foreach (int i in ListBoxGenre.GetSelectedIndices())
            {
                genres = genres + ListBoxGenre.Items[i] + ",";
            }
            if (genres.Length > 0)
                genres = genres.Remove(genres.Length - 1);

            string F_path = "~/book_img/book2.png";
            string filename = Path.GetFileName(FileUpload1.PostedFile.FileName);

            if (filename == "" || filename == null)
            {
                F_path = filepath; 
            }
            else
            {
                FileUpload1.SaveAs(Server.MapPath("~/book_img/" + filename));
                F_path = "~/book_img/" + filename;
            }

            cmd = new SqlCommand("sp_Insert_Up_Del_BookInventory", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            //  AddParameter();
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@StatementType", "Update");
            cmd.Parameters.AddWithValue("@book_id", txtBookID.Text);
            cmd.Parameters.AddWithValue("@book_name", txtBookName.Text);
            cmd.Parameters.AddWithValue("@author_name", ddlAuthor.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@publisher_name", ddlPublisherName.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@publish_date", txtPublishDate.Text);
            cmd.Parameters.AddWithValue("@language", ddlLanguage.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@edition", txtEdition.Text);
            cmd.Parameters.AddWithValue("@book_cost", txtbookCost.Text);
            cmd.Parameters.AddWithValue("@no_of_pages", txtPages.Text);
            cmd.Parameters.AddWithValue("@book_description", txtBookDesc.Text);
            cmd.Parameters.AddWithValue("@genre", genres);
            cmd.Parameters.AddWithValue("@actual_stock", A_stock.ToString());
            cmd.Parameters.AddWithValue("@current_stock", C_stock.ToString());
            cmd.Parameters.AddWithValue("@book_img_link", F_path);

    

            if (dbcon.InsertUpdateData(cmd))
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Success','Book Updated Successfully','success')", true);
            }
            else
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Error','Error! Record not Updated ...try again','error')", true);
            }
            ClearControl();
            Autogenrate();
            BindGridData();
        }

        private void DeleteBooks()
        {
            cmd = new SqlCommand("sp_Insert_Up_Del_BookInventory", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@StatementType", "Delete");
            cmd.Parameters.AddWithValue("@book_id", txtBookID.Text.Trim());
            cmd.Parameters.AddWithValue("@book_name", "");
            cmd.Parameters.AddWithValue("@genre", "");
            cmd.Parameters.AddWithValue("@author_name", "");
            cmd.Parameters.AddWithValue("@publisher_name", "");
            cmd.Parameters.AddWithValue("@publish_date", "");
            cmd.Parameters.AddWithValue("@language", "");
            cmd.Parameters.AddWithValue("@edition", "");
            cmd.Parameters.AddWithValue("@book_cost", "");
            cmd.Parameters.AddWithValue("@no_of_pages", "");
            cmd.Parameters.AddWithValue("@book_description", "");
            cmd.Parameters.AddWithValue("@actual_stock", "");
            cmd.Parameters.AddWithValue("@current_stock", "");
            cmd.Parameters.AddWithValue("@book_img_link", "");

            if (dbcon.InsertUpdateData(cmd))
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Success','Book Deleted Successfully','success')", true);
                txtBookID.Text = txtBookName.Text = txtPublishDate.Text = "";
                txtEdition.Text = txtbookCost.Text = txtPages.Text = "";
                txtBookDesc.Text = txtActualStock.Text = txtCurrentStock.Text = "";
            }
            else
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert",
                    "swal('Error','Error! Record not Deleted ...try again','error')", true);
            }
            ClearControl();
            Autogenrate();
            BindGridData();
        }

        public void Autogenrate()
        {
            cmd = new SqlCommand("select max(book_id) as ID from book_master_tbl", dbcon.GetCon());
            dbcon.OpenCon();
            object result = cmd.ExecuteScalar();
            dbcon.CloseCon();

            if (result == DBNull.Value || result == null)
                txtBookID.Text = "101";
            else
            {
                int r = Convert.ToInt32(result) + 1;
                txtBookID.Text = r.ToString();
            }
        }

        private void ClearControl()
        {
            txtBookName.Text = txtActualStock.Text = txtbookCost.Text =
                txtBookDesc.Text = txtCurrentStock.Text = txtEdition.Text =
                txtIssuedBooks.Text = txtPages.Text = txtPublishDate.Text = "";
            ddlAuthor.SelectedIndex = -1;
            ddlPublisherName.SelectedIndex = -1;
            FileUpload1.PostedFile.InputStream.Dispose();
            ImgPhoto.ImageUrl = "../Imgs/book11.png";
        }

        public void AddParameter()
        {
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@book_id", txtBookID.Text);
            cmd.Parameters.AddWithValue("@book_name", txtBookName.Text);
            cmd.Parameters.AddWithValue("@author_name", ddlAuthor.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@publisher_name", ddlPublisherName.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@publish_date", txtPublishDate.Text);
            cmd.Parameters.AddWithValue("@language", ddlLanguage.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@edition", txtEdition.Text);
            cmd.Parameters.AddWithValue("@book_cost", txtbookCost.Text);
            cmd.Parameters.AddWithValue("@no_of_pages", txtPages.Text);
            cmd.Parameters.AddWithValue("@book_description", txtBookDesc.Text);
            cmd.Parameters.AddWithValue("@actual_stock", txtActualStock.Text);
            cmd.Parameters.AddWithValue("@current_stock", txtCurrentStock.Text);
        }

        private void SearchBooks()
        {
            cmd = new SqlCommand("spgetBookBYID", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.Clear();
            // FIX 4: was "txtBookID.Text" (string literal) — must use the actual control value
            cmd.Parameters.AddWithValue("@book_id", txtBookID.Text);
            DataTable dt2 = dbcon.Load_Data(cmd);

            if (dt2.Rows.Count >= 1)
            {
                txtBookName.Text = dt2.Rows[0]["book_name"].ToString();
                txtPublishDate.Text = dt2.Rows[0]["publisher_date"].ToString();
                txtEdition.Text = dt2.Rows[0]["edition"].ToString();
                txtbookCost.Text = dt2.Rows[0]["book_cost"].ToString().Trim();
                txtPages.Text = dt2.Rows[0]["no_of_pages"].ToString().Trim();
                txtActualStock.Text = dt2.Rows[0]["actual_stock"].ToString().Trim();
                txtCurrentStock.Text = dt2.Rows[0]["current_stock"].ToString().Trim();
                txtBookDesc.Text = dt2.Rows[0]["book_description"].ToString();
                txtIssuedBooks.Text = "" + (
                    Convert.ToInt32(dt2.Rows[0]["actual_stock"].ToString()) -
                    Convert.ToInt32(dt2.Rows[0]["current_stock"].ToString()));

                ddlLanguage.SelectedValue = dt2.Rows[0]["language"].ToString().Trim();
                ddlPublisherName.SelectedValue = dt2.Rows[0]["publisher_name"].ToString().Trim();
                ddlAuthor.SelectedValue = dt2.Rows[0]["author_name"].ToString().Trim();

                ListBoxGenre.ClearSelection();
                string[] genre = dt2.Rows[0]["genre"].ToString().Trim().Split(',');
                for (int i = 0; i < genre.Length; i++)
                {
                    for (int j = 0; j < ListBoxGenre.Items.Count; j++)
                    {
                        if (ListBoxGenre.Items[j].ToString() == genre[i])
                            ListBoxGenre.Items[j].Selected = true;
                    }
                }

                actual_stock = Convert.ToInt32(dt2.Rows[0]["actual_stock"].ToString().Trim());
                current_stock = Convert.ToInt32(dt2.Rows[0]["current_stock"].ToString().Trim());
                issued_books = actual_stock - current_stock;
                filepath = dt2.Rows[0]["book_img_link"].ToString();
                if (filepath != "" || filepath != null)
                {
                    ImgPhoto.ImageUrl = filepath;
                }
            }
            else
            {
                Response.Write("<script>alert('Invalid Book ID');</script>");
                ClearControl();
            }
        }
        private void BindGridData()
        {
            cmd = new SqlCommand("sp_Insert_Up_Del_BookInventory", dbcon.GetCon());
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@StatementType", "Select");
            GridView1.DataSource = dbcon.Load_Data(cmd);
            GridView1.DataBind();
        }
    }
}