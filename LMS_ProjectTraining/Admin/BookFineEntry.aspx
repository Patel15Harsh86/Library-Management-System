<%@ Page Title="book Fine" Language="C#" MasterPageFile="~/Admin/AdminSite.Master" AutoEventWireup="true" CodeBehind="BookFineEntry.aspx.cs" Inherits="LMS_ProjectTraining.Admin.BookFineEntry" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .fine-box {
            background: #fff3cd;
            border: 1px solid #ffc107;
            border-radius: 8px;
            padding: 20px;
            margin: 20px 0;
        }
        .fine-amount {
            font-size: 2rem;
            font-weight: bold;
            color: #dc3545;
        }
        .card-icons img {
            height: 30px;
            margin-right: 6px;
        }
        .section-title {
            border-bottom: 2px solid #007bff;
            padding-bottom: 8px;
            margin-bottom: 16px;
            color: #007bff;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-3">

        <%-- STEP 1: Fine Info Panel --%>
        <div id="A1" runat="server">
            <div class="fine-box text-center">
                <h4>Hello, <asp:Label ID="lblMembername" runat="server" Text="" CssClass="text-primary"></asp:Label> 👋</h4>
                <p class="mt-2">Your book is overdue. Please pay the fine to return the book.</p>
                <p>Fine Amount (Rs.):</p>
                <div class="fine-amount">
                    ₹ <asp:Label ID="lblfine" runat="server" Text="0"></asp:Label>
                </div>
                <br />
                <asp:Button ID="btnNext" CssClass="btn btn-primary btn-lg mt-2"
                    runat="server" Text="Continue to Pay →"
                    OnClick="btnNext_Click" />
            </div>
        </div>

        <%-- STEP 2: Billing + Payment Panel --%>
        <div id="A2" runat="server" visible="false">
            <div class="row">

                <%-- LEFT: Billing Address --%>
                <div class="col-md-6">
                    <h4 class="section-title">🏠 Billing Address</h4>

                    <div class="form-group">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtFullName" CssClass="form-control" runat="server" placeholder="John M. Doe" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtFullName"
                            ErrorMessage="Full Name is required" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>Email</label>
                        <asp:TextBox ID="txtEmail" CssClass="form-control" runat="server" placeholder="john@example.com" TextMode="Email" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>Address</label>
                        <asp:TextBox ID="txtaddress" CssClass="form-control" runat="server" placeholder="542 W. 15th Street" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtaddress"
                            ErrorMessage="Address is required" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>City</label>
                        <asp:TextBox ID="txtCity" CssClass="form-control" runat="server" placeholder="New York" />
                    </div>

                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label>State</label>
                            <asp:TextBox ID="txtstate" CssClass="form-control" runat="server" placeholder="NY" />
                        </div>
                        <div class="col-md-6 form-group">
                            <label>Zip</label>
                            <asp:TextBox ID="txtzip" CssClass="form-control" runat="server" placeholder="10001" />
                        </div>
                    </div>

                   
                </div>

                <%-- RIGHT: Payment --%>
                <div class="col-md-6">
                    <h4 class="section-title">💳 Payment</h4>

                    <p><strong>Accepted Cards:</strong></p>
                    <div class="card-icons mb-3">
                        <img src="https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png" alt="Visa" />
                        <img src="https://upload.wikimedia.org/wikipedia/commons/2/2a/Mastercard-logo.svg" alt="Mastercard" />
                        <img src="https://upload.wikimedia.org/wikipedia/commons/f/fa/American_Express_logo_%282018%29.svg" alt="Amex" />
                        <img src="https://upload.wikimedia.org/wikipedia/commons/b/b5/PayPal.svg" alt="PayPal" />
                    </div>

                    <div class="form-group">
                        <label>Amount (Rs.)</label>
                        <asp:TextBox ID="txtAmount" CssClass="form-control" runat="server" ReadOnly="true" />
                    </div>

                    <div class="form-group">
                        <label>Payment Option</label>
                        <asp:DropDownList ID="DropDownList1" CssClass="form-control" runat="server">
                            <asp:ListItem Text="Select" Value="Select"></asp:ListItem>
                            <asp:ListItem Text="Cash" Value="Cash"></asp:ListItem>
                            <asp:ListItem Text="Card" Value="Card"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="DropDownList1"
                            InitialValue="Select" ErrorMessage="Select a payment option"
                            ForeColor="Red" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>Name on Card</label>
                        <asp:TextBox ID="txtNameOnCard" CssClass="form-control" runat="server" placeholder="John M. Doe" />
                    </div>

                    <div class="form-group">
                        <label>Credit Card Number</label>
                        <asp:TextBox ID="txtcardNumber" CssClass="form-control" runat="server" placeholder="1111-2222-3333-4444" />
                    </div>

                    <div class="form-group">
                        <label>Exp Month</label>
                        <asp:TextBox ID="txtExpmonth" CssClass="form-control" runat="server" placeholder="September" />
                    </div>

                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label>Exp Year</label>
                            <asp:TextBox ID="txtexpyear" CssClass="form-control" runat="server" placeholder="2028" />
                        </div>
                        <div class="col-md-6 form-group">
                            <label>CVV</label>
                            <asp:TextBox ID="txtcvv" CssClass="form-control" runat="server" placeholder="356" TextMode="Password" />
                        </div>
                    </div>

                    <div class="form-check mb-3">
                        <input type="checkbox" class="form-check-input" id="chkSameAddress" checked />
                        <label class="form-check-label" for="chkSameAddress">Shipping address same as billing</label>
                    </div>

                    <asp:Button ID="btnsubmit" runat="server"
                        CssClass="btn btn-success btn-block btn-lg"
                        Text="✔ Continue to Checkout"
                        OnClick="btnsubmit_Click"
                         ValidationGroup="paymentbtn"/>
                </div>
            </div>
        </div>

    </div>
</asp:Content>