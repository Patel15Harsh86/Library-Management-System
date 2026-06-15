<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="LMS_ProjectTraining.SignUp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sign Up</title>
        <meta charset =" utf-8 " />
     <link rel="shortcut icon" href="Logoimg/Icon.png"/>
 <meta name="viewport" content="width=device-width, initial-scale=1">

    <%--1-Bootstap CSS--%>
    <link href="Bootstarp/css/bootstrap.min.css" rel="stylesheet" />
            
    <%--2-Database CSS--%>
    <link href="datatable/css/dataTables.dataTables.min.css" rel="stylesheet" />

    <%--3-Fontawesome CSS--%>
    <link href="fontawesome/fontawesome-free-7.2.0-web/css/all.css" rel="stylesheet" />
        

    <%--4-Jquery js--%>
   <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script> 

<%--    5- Popper JS--%>
    <script src="Bootstarp/js/popper.min.js"></script>


<%--    6-Bootstrap JS--%>
    <script src="Bootstarp/js/bootstrap.min.js"></script>

    <%--    SweetAlert--%>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/1.1.3/sweetalert.min.css" />
<script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/1.1.3/sweetalert.min.js"></script>

</head>
<body>
    <form id="form1" runat="server">
                <div>
  <nav class="navbar navbar-expand-sm navbar-dark bg-primary">
    
    <a class="navbar-brand" href="default.aspx">
      <img src="Logoimg/Icon.png" alt="logo" width="49" height="49" />
      LMS Application
    </a>

    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#collapsibleNavbar">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="collapsibleNavbar">
      
      <ul class="navbar-nav">
        
        <li class="nav-item">
          <a class="nav-link" href="default.aspx"><b>Home</b></a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="#"><b>Library Collection</b></a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="#"><b>Archives</b></a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="#"><b>Publications</b></a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="#"><b>Gallery</b></a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="#"><b>Contact Us</b></a>
        </li>

      </ul>

    </div>

      <%--Navbar Right icon--%>

      <div class="pmd-navbar-right-icon ml-auto">
         <%-- <a class="btn btn-sm btn-primary" href="#">SignUp</a>--%>
           <a class="btn btn-sm btn-primary" href="login.aspx">Sign In</a>
      </div>
  </nav>
    

            <div class="jumbotron text-center alert alert-primary" style=""margin-bottom: 0;">
                <h1>Library Management System </h1>
                <p>Building community. Inspiring readers. Expanding book access!</p>
            </div>


            <div class="container-fluid">
    <div class="row">
        <div class="col-sm-2 border border-info">
            <h2>Filter</h2>
            
            <p>Top Search.</p>

            <ul class="nav nav-pills flex-column">
                <li class="nav-item">
                    <a class="nav-link active" href="#">Active</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#">Link</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#">Link</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link disabled" href="#">Disabled</a>
                </li>
            </ul>

            <hr class="d-sm-none">
        </div>

        <div class="col-sm-10 border border-info">
         

            <%--Write Your code here--%>



                        <%--Login Screen--%>
            <div class="container mt-3">
  <h2>Create a New Account</h2>
  <br/>
  <!-- Nav tabs -->
  <ul class="nav nav-tabs">
    <li class="nav-item">
      <a class="nav-link active" data-bs-toggle="tab" href="#signup">Sign Up</a>
    </li>
    
    
  </ul>

  <!-- Tab panes -->
  <div class="tab-content">
    <div id="signup" class="container tab-pane active"><br>
      <h3>Sign Up</h3>
      <p></p>

        <%--design login Form--%>

            <div class="container">
            <div class="row">
                <div class="col-md-12 mx-auto">
                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                        <div class="col text-center">
                            <img width="300" src="Logoimg/signuppress.png"/>
                        </div>
                    </div>
                            <div class="row">
                                <div class="col">
                                    <center>
                                        <h3>Member/User Sign Up</h3>
                                    </center>
                                </div>
                                <hr />
                            </div>
                             <div class="row align-items-start">
                                <div class="col-4">
                                    <label>Member ID</label>
                                    <div class="form-group">
<asp:TextBox ID="txtMemberID" runat="server" 
    placeholder="Member ID" 
    Enabled="false"
    CssClass="form-control">
</asp:TextBox>                               </div>

                                     <br/>
                                    <label>Password</label>
                                    <div class="form-group">
                                        <asp:TextBox ID="txtPassword" CssClass="form-control" placeholder="Password" TextMode="Password" runat="server"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Valid Password" ControlToValidate="txtPassword" Display="Dynamic" ForeColor="Red" SetFocusOnError="True"></asp:RequiredFieldValidator>
                                        
                                    </div>


                                       <br/>
                                       <label>Full Name</label>
                                  <div class="form-group">
                                     <asp:TextBox ID="txtFullName" CssClass="form-control" placeholder="Full Name"  runat="server" ClientIDMode="AutoID"></asp:TextBox>
                                      <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter full name" ControlToValidate="txtFullName" Display="Dynamic" ForeColor="#CC0000" SetFocusOnError="True"></asp:RequiredFieldValidator>
                                      </div>
                                    <br />

                                 


                                        

<%--                                    <div class="form-group">
                                        <a href="SignUp.aspx">
                                            <input type="button" class="btn btn-info btn-lg btn-block" value="Sign Up" />
                                        </a>
                                    </div>
                                </div>--%>
                            </div>


                                 <div class="col-4">

                                        
                                       <label>Date of Birth</label>
                                  <div class="form-group">
                                     <asp:TextBox ID="txtDOB" CssClass="form-control" placeholder="DOB" TextMode="Date"  runat="server"></asp:TextBox>
                                  </div>

                                     <br/>
                                       <label>Contact No.</label>
                                  <div class="form-group">
                                     <asp:TextBox ID="txtContactNo" CssClass="form-control" placeholder="Contact No."  runat="server"></asp:TextBox>
                                  </div>

                                       <br/>
                                       <label>EmailID</label>
                                  <div class="form-group">
                                     <asp:TextBox ID="txtEmail" CssClass="form-control" placeholder="Email" TextMode="Email"  runat="server"></asp:TextBox>
                                      <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="enter valid email" ControlToValidate="txtEmail" Display="Dynamic" ForeColor="#CC0000" SetFocusOnError="True"></asp:RequiredFieldValidator>
                                      
                                      </div>

                                 
                                 
                                 </div>

                                 <div class="col-4">

                                     
                                   <%-- // all state name for drop down--%>
                                       <label>State</label>
                                  <div class="form-group">
<asp:DropDownList ID="ddlState" CssClass="form-control" runat="server">
    <asp:ListItem Text="Select" Value="Select"></asp:ListItem>
                                            <asp:ListItem Text="Andhra Pradesh" Value="Andhra Pradesh" />
        <asp:ListItem Text="Arunachal Pradesh" Value="Arunachal Pradesh" />
        <asp:ListItem Text="Assam" Value="Assam" />
        <asp:ListItem Text="Bihar" Value="Bihar" />
        <asp:ListItem Text="Chhattisgarh" Value="Chhattisgarh" />
        <asp:ListItem Text="Goa" Value="Goa" />
        <asp:ListItem Text="Gujarat" Value="Gujarat" />
        <asp:ListItem Text="Haryana" Value="Haryana" />
        <asp:ListItem Text="Himachal Pradesh" Value="Himachal Pradesh" />
        <asp:ListItem Text="Jammu and Kashmir" Value="Jammu and Kashmir" />
        <asp:ListItem Text="Jharkhand" Value="Jharkhand" />
        <asp:ListItem Text="Karnataka" Value="Karnataka" />
        <asp:ListItem Text="Kerala" Value="Kerala" />
        <asp:ListItem Text="Madhya Pradesh" Value="Madhya Pradesh" />
        <asp:ListItem Text="Maharashtra" Value="Maharashtra" />
        <asp:ListItem Text="Manipur" Value="Manipur" />
        <asp:ListItem Text="Meghalaya" Value="Meghalaya" />
        <asp:ListItem Text="Mizoram" Value="Mizoram" />
        <asp:ListItem Text="Nagaland" Value="Nagaland" />
        <asp:ListItem Text="Odisha" Value="Odisha" />
        <asp:ListItem Text="Punjab" Value="Punjab" />
        <asp:ListItem Text="Rajasthan" Value="Rajasthan" />
        <asp:ListItem Text="Sikkim" Value="Sikkim" />
        <asp:ListItem Text="Tamil Nadu" Value="Tamil Nadu" />
        <asp:ListItem Text="Telangana" Value="Telangana" />
        <asp:ListItem Text="Tripura" Value="Tripura" />
        <asp:ListItem Text="Uttar Pradesh" Value="Uttar Pradesh" />
        <asp:ListItem Text="Uttarakhand" Value="Uttarakhand" />
        <asp:ListItem Text="West Bengal" Value="West Bengal" />
                                      </asp:DropDownList>
                                      </div>

                                        <br/>
                                                 <label>City</label>
                                            <div class="form-group">
                                               <asp:TextBox ID="txtCity" CssClass="form-control" placeholder="City"  runat="server"></asp:TextBox>
                                            </div>

                                      <br/>
                                            <label>PIN</label>
                                        <div class="form-group">
                                           
                                           <asp:TextBox ID="txtPIN" CssClass="form-control" placeholder="PIN CODE"   runat="server"></asp:TextBox>
                                        </div>



                                 </div>

                              
                            <div class="row
                        <div class="col-12">
                            
                    <label>Full Address</label>
                <div class="form-group">
<asp:TextBox ID="txtAddress" CssClass="form-control" placeholder="Address" TextMode="MultiLine" Rows="4" style="width:200px;" runat="server"></asp:TextBox>
            </div>
        </div>
                     </div>
                                 <div class="row">
                             <div class="col-3">
                     <div class="form-group">
                         <br/><br/><br/>
<asp:Button ID="btnSignup" CssClass="btn btn-success btn-lg btn-block" style="width:200px;" runat="server" Text="Sign Up" OnClick="btnSignup_Click" />

                 </div>
                                 </div>

                                
                                </div>
                            </div>

                    <a href="#"><< Back to Home screen</a>
                </div>
            </div>
        </div>
    


        <!---design end--->
    </div>


    <!---Admin design end--->
    </div>
            </div>
   


            <!---End Login Scren--->



        
    </div>
</div>



            <br />

<div class="jumbotron text-center alert alert-danger" style="margin-bottom: 0; border: 2px solid red">
    <p>Footer</p>

    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <div class="footer-pad">
                    <h4>Heading1</h4>
                    <ul class="list-unstyled">
                        <li><a href="#">x</a></li>
                        <li><a href="#">Payment Center</a></li>
                        <li><a href="#">News and updates</a></li>
                    </ul>
                </div>
            </div>

            <div class="col-md-4">
                <div class="footer-pad">
                    <h4>Heading1</h4>
                    <ul class="list-unstyled">
                        <li><a href="#">x</a></li>
                        <li><a href="#">Website</a></li>
                        <li><a href="#">Disclaimer</a></li>
                    </ul>
                </div>
            </div>

            <div class="col-md-4">
                <h4>Follow Us</h4>
                <ul class="social-network social-circle">
                    <li>
                        <a href="#" title="Facebook">
                            <i class="fa fa-facebook">Facebook</i>
                        </a>
                    </li>
                </ul>
            </div>
        </div>

        <div class="row">
            <div class="col-md-12 fa-copyright border-dark">
                <p class="text-center">
                    &copy; Copyright 2023 - XYZ Library. All rights reserved.
                </p>
            </div>
        </div>
    </div>
</div>







        </div>
    </form>
</body>
</html>
