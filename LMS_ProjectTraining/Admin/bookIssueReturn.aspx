<%@ Page Title="bookIssueReturn" Language="C#" MasterPageFile="~/Admin/AdminSite.Master" AutoEventWireup="true" CodeBehind="bookIssueReturn.aspx.cs" Inherits="LMS_ProjectTraining.Admin.bookIssueReturn" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>

   <script type="text/javascript">
       $(document).ready(function () {
           var table = $('#GridView1');
           // Only initialize DataTables if thead has columns (i.e. data exists)
           if (table.find('thead tr th').length > 0) {
               table.DataTable({
                   "paging": true,
                   "searching": true,
                   "ordering": true,
                   "pageLength": 10
               });
           }
       });
   </script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">

        <div class="row">
            <div class="col-md-5">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h4>Book Issuing</h4>
                                </center>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <center>
                                    <img width="100px" src="../book_img/Bookk.png"/>
                                </center>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <hr>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <label>Member ID</label>
                                <div class="form-group">
                                    <asp:TextBox ID="txtMemID" CssClass="form-control" runat="server" placeholder="Member ID"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                        ErrorMessage="*Enter Valid Member ID" 
                                        ControlToValidate="txtMemID" 
                                        Display="Dynamic" 
                                        ForeColor="Red" 
                                        ValidationGroup="S1">
                                    </asp:RequiredFieldValidator>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label>Book ID</label>
                                <div class="input-group">
                                    <asp:TextBox ID="txtBookID" class="form-control" runat="server" placeholder="Book ID"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                                        ErrorMessage="*Enter Valid Book ID" 
                                        ControlToValidate="txtBookID" 
                                        Display="Dynamic" 
                                        ForeColor="Red" 
                                        ValidationGroup="S1">
                                    </asp:RequiredFieldValidator>
                                    <asp:Button ID="btnSearch" class="btn btn-dark" runat="server" 
                                        Text="Search" 
                                        OnClick="btnSearch_Click" 
                                        ValidationGroup="S1" />
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <label>Member Name</label>
                                <div class="form-group">
                                    <asp:TextBox ID="txtMemName" CssClass="form-control" runat="server" 
                                        placeholder="Member Name" 
                                        ReadOnly="True">
                                    </asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label>Book Name</label>
                                <div class="form-group">
                                    <asp:TextBox ID="txtBookName" CssClass="form-control" runat="server" 
                                        placeholder="Book Name" 
                                        ReadOnly="True">
                                    </asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <label>Issue Date</label>
                                <div class="form-group">
                                    <asp:TextBox ID="txtIssueDate" CssClass="form-control" runat="server" 
                                        placeholder="Start Date" 
                                        TextMode="Date">
                                    </asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label>Due Date</label>
                                <div class="form-group">
                                    <asp:TextBox ID="txtDueDate" CssClass="form-control" runat="server" 
                                        placeholder="End Date" 
                                        TextMode="Date">
                                    </asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-6">
                                <asp:Button ID="btnIssue" class="btn btn-lg btn-block btn-primary" 
                                    runat="server" 
                                    Text="Issue" 
                                    OnClick="btnIssue_Click" />
                            </div>
                            <div class="col-6">
                                <asp:Button ID="btnReturn" class="btn btn-lg btn-block btn-success" 
                                    runat="server" 
                                    Text="Return" 
                                    OnClick="btnReturn_Click" />
                            </div>
                        </div>
                    </div>
                </div>
                <a href="AdminHome.aspx"><< Back to Home</a>
                <br />
                <br />
            </div>

            <div class="col-md-7">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h4>Issued Book List</h4>
                                </center>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <hr>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <asp:GridView 
                                    class="table table-striped table-bordered table-sm" 
                                    ID="GridView1" 
                                    ClientIDMode="Static"
                                    UseAccessibleHeader="True"
                                    Font-Size="Small" 
                                    runat="server" 
                                    AutoGenerateColumns="False" 
                                    EmptyDataText="No Record found..."
                                     OnRowDataBound="GridView1_RowDataBound">
                                    <Columns>
                                        <asp:BoundField DataField="member_id" HeaderText="Member ID" SortExpression="member_id" />
                                        <asp:BoundField DataField="member_name" HeaderText="Member Name" SortExpression="member_name" />
                                        <asp:BoundField DataField="book_id" HeaderText="Book ID" SortExpression="book_id" />
                                        <asp:BoundField DataField="book_name" HeaderText="Book Name" SortExpression="book_name" />
                                        <asp:BoundField DataField="issue_date" HeaderText="Issue Date" SortExpression="issue_date" />
                                        <asp:BoundField DataField="due_date" HeaderText="Due Date" SortExpression="due_date" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>