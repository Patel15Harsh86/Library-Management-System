<%@ Page Title="Issue/Return book report" Language="C#" MasterPageFile="~/UserScreen/User.Master" AutoEventWireup="true" CodeBehind="uReport.aspx.cs" Inherits="LMS_ProjectTraining.UserScreen.uReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css" />
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
    <style>
        .overdue-row td { background-color: palevioletred !important; color: white !important; }
    </style>
    <script type="text/javascript">
        $(document).ready(function () {
            $('.table').DataTable({
                "paging": true,
                "searching": true,
                "ordering": true,
                "pageLength": 10,
                "retrieve": true,
                "destroy": true,
                "rowCallback": function (row, data) {
                    var dueDateStr = $.trim(data[5]);
                    if (dueDateStr && dueDateStr !== '') {
                        var parts = dueDateStr.split('-');
                        var dueDate = new Date(parts[0], parts[1] - 1, parts[2]);
                        var today = new Date();
                        today.setHours(0, 0, 0, 0);
                        if (today > dueDate) {
                            $(row).addClass('overdue-row');
                        }
                    }
                }
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div class="container">
      <div class="row">
          <div class="col-md-12">
              <div class="card">
                  <div class="card-body">
                      <div class="row">
                          <div class="col">
                              <center>
                                  <img width="100px" src="../book_img/Bookk.png" />
                              </center>
                          </div>
                      </div>
                      <div class="row">
                          <div class="col">
                              <center>
                                  <h4>Your Issued Books</h4>
                                  <asp:Label class="badge badge-pill badge-info" ID="Label2" runat="server" Text="your books info"></asp:Label>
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
<asp:GridView class="table table-striped table-bordered" ID="GridView1" runat="server" OnRowDataBound="GridView1_RowDataBound" UseAccessibleHeader="true"></asp:GridView>                          </div>
                      </div>
                  </div>
              </div>
          </div>
      </div>
  </div>
</asp:Content>
