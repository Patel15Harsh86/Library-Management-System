<%@ Page Title="Add_publisher" Language="C#" MasterPageFile="~/Admin/AdminSite.Master" AutoEventWireup="true" CodeBehind="Add_publisher.aspx.cs" Inherits="LMS_ProjectTraining.Admin.Add_publisher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
        <div class="row">
            <div class="col-4 border">
                <div class="row">
                    <div class="col-12">
                        <h4>Add Publisher</h4>
                        <div class="form-group">
                            <asp:TextBox ID="txtpublisherID" CssClass="form-control" placeholder="Publisher ID" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <asp:TextBox ID="txtpublisherName" CssClass="form-control" placeholder="Publisher Name" runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="RequiredFieldValidator1"
                                runat="server"
                                ControlToValidate="txtpublisherName"
                                ErrorMessage="Publisher Name is required"
                                ValidationGroup="btn_Save"
                                ForeColor="Red"
                                Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <asp:Button ID="btnAdd" CssClass="btn btn-success" ValidationGroup="btn_Save" runat="server" Text="Add" OnClick="btnAdd_Click" />
                            <asp:Button ID="btnupdate" CssClass="btn btn-info" runat="server" Text="Update" OnClick="btnupdate_Click" />
                            <asp:Button ID="btnCancel" CssClass="btn btn-danger" runat="server" Text="Cancel" OnClick="btnCancel_Click" />
                        </div>
                        <div class="form-group">
                            <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-8 border">
                <div class="table table-responsive">
                    <h4>Show All Publisher List</h4>
                    <asp:Repeater ID="RptPublisher" runat="server" OnItemCommand="RptPublisher_ItemCommand">
                        <HeaderTemplate>
                            <table class="table table-bordered table-hover">
                                <thead class="alert-info">
                                    <tr>
                                        <th><span>Publisher ID</span></th>
                                        <th><span>Publisher Name</span></th>
                                        <th><span>Action</span></th>
                                    </tr>
                                </thead>
                                <tbody>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("publisher_id") %></td>
                                <td><%# Eval("publisher_name") %></td>
                                <td style="width:18%">
                                    <asp:LinkButton ID="lnkEdit" runat="server"
                                        CommandName="edit"
                                        CommandArgument='<%# Eval("publisher_id") %>'
                                        ToolTip="Edit"
                                        style="margin-right:5px;">
                                        <span style="background-color:#17a2b8; padding:6px 10px; border-radius:4px; color:white;">
                                            <i class="fa fa-pencil"></i>
                                        </span>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="lnkDelete" runat="server"
                                        CommandName="delete"
                                        CommandArgument='<%# Eval("publisher_id") %>'
                                        ToolTip="Delete"
                                        OnClientClick="return confirm('Are you sure you want to delete this publisher?');">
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
    </div>
</asp:Content>