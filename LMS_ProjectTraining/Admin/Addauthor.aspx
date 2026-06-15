<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminSite.Master"
    AutoEventWireup="true"
    CodeBehind="Addauthor.aspx.cs"
    Inherits="LMS_ProjectTraining.Admin.Addauthor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%--sweetalert--%>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/1.1.3/sweetalert.min.css" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/1.1.3/sweetalert.min.js"></script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container border">
        <div class="row">
            <div class="col-lg-10 px-lg-4">
                <h4 class="text-base text-primary text-uppercase mb-4 text-center">Add Author
                </h4>
            </div>
        </div>
        <div class="row">
            <div class="col-lg-6 px-lg-4">
                <div class="form-group mb-4">
                    <label>Author ID</label>
                    <asp:TextBox ID="txtID" runat="server"
                        CssClass="form-control border-0 shadow form-control-lg text-base"
                        placeholder="Author ID">
                    </asp:TextBox>
                </div>
            </div>
            <div class="col-lg-6 px-lg-4">
                <div class="form-group mb-4">
                    <label>Author Name</label>
                    <asp:TextBox ID="txtAuthorName" runat="server"
                        CssClass="form-control border-0 shadow form-control-lg text-base"
                        placeholder="Author Name">
                    </asp:TextBox>
                </div>
            </div>
            <div class="col-lg-6 px-lg-4">
                <div class="form-group mb-4">
                    <asp:Button ID="btnAdd" runat="server"
                        Text="Submit"
                        CssClass="btn btn-success"
                        Height="40px"
                        Width="120px"
                        OnClick="btnAdd_Click" />

                    <asp:Button ID="btnupdate" CssClass="btn btn-info" runat="server" Text="Update" Height="40px"
Width="120px" Visible="false" OnClick="btnupdate_Click"/>
                    <asp:Button ID="btncancel" CssClass="btn btn-danger" runat="server" Text="Cancel"  Height="40px"
Width="120px" Visible="false" OnClick="btncancel_Click"/>
                </div>
            </div>
        </div>
    </div>


    <div class="container">
        <div class="row">
            <div class="table-responsive">
                <h4>Author List</h4>
                <hr />
                <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
                    <HeaderTemplate>
                        <table class="table table-bordered table-hover">
                            <thead class="alert-info">
                                <tr>
                                    <th><span>Author ID</span> </th>
                                    <th><span>Author Name</span> </th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>

                   <ItemTemplate>
    <tr>
        <td><%#Eval("author_id") %></td>
        <td><%#Eval("author_name") %></td>
        <td style="width:10%">
            <%-- Edit Button --%>
            <asp:LinkButton ID="lnkEdit" runat="server"
                CommandName="edit"
                CommandArgument='<%#Eval("author_id") %>'
                ToolTip="Edit"
                style="margin-right:5px;">
                <span style="background-color:#17a2b8; padding:6px 10px; border-radius:4px; color:white;">
                    <i class="fa fa-pencil"></i>
                </span>
            </asp:LinkButton>

            <%-- Delete Button --%>
            <asp:LinkButton ID="lnkDelete" runat="server"
                CommandName="delete"
                CommandArgument='<%#Eval("author_id") %>'
                ToolTip="Delete"
                OnClientClick="return confirm('Are you sure you want to delete this author?');">
                <span style="background-color:#dc3545; padding:6px 10px; border-radius:4px; color:white;">
                    <i class="fa fa-trash"></i>
                </span>
            </asp:LinkButton>
        </td>
    </tr>
</ItemTemplate>
                    <FooterTemplate>
                           </tbody>
                       </table>
                    </FooterTemplate>

                 

                </asp:Repeater>
            </div>
        </div>
    </div>


</asp:Content>
