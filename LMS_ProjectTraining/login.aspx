<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="LMS_ProjectTraining.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
     <link rel="shortcut icon" href="Logoimg/Icon.png"/>
        <meta charset =" utf-8 " />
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


</head>
<body>
    <form id="form1" runat="server">

     



               <div>
  <nav class="navbar navbar-expand-sm navbar-dark bg-primary">
    
    <a class="navbar-brand" href="default.aspx">
      <img src="Logoimg/Icon.png" alt="logo" width="49" height="49" />
      LMS Application
    </a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-target="#collapsibleNavbar">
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

      <div class="pmd-navbar-right-icon ms-auto">
          <a class="btn btn-sm btn-primary" href="SignUp.aspx">SignUp</a>
      </div>
  </nav>
    

            <div class="jumbotron text-center alert alert-primary" style="margin-bottom: 0;">
            <div class="jumbotron text-center alert alert-primary" style="margin-bottom: 0;">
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

            <%--Login Screen--%>
            <div class="container mt-3">
  <h2>Login Panel</h2>
  <br/>
  <!-- Nav tabs -->
  <ul class="nav nav-tabs">
    <li class="nav-item">
      <a class="nav-link active" data-bs-toggle="tab" href="#home">User Login</a>
    </li>
    <li class="nav-item">
      <a class="nav-link" data-bs-toggle="tab" href="#menu1">Admin Login</a>
    </li>
    
  </ul>

  <!-- Tab panes -->
  <div class="tab-content">
    <div id="home" class="container tab-pane active"><br>
      <h3>User Login</h3>
      <p></p>

        <%--design login Form--%>

            <div class="container">
            <div class="row">
                <div class="col-md-6 mx-auto">
                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="row">
                                    <div class="col">
                                        <img width="150" src="Logoimg/user.png" />
                                        </center>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col">
                                    <center>
                                        <h3>Member/User Login</h3>
                                    </center>
                                </div>
                            </div>
                             <div class="row">
                                <div class="col">
                                    <label>Member ID</label>
                                    <div class="form-group">
                                        <asp:TextBox ID="txtMemberID" CssClass="form-control" placeholder="Member ID" runat="server"></asp:TextBox>
                                    </div>

                                    <label>Password</label>
                                    <div class="form-group">
                                        <asp:TextBox ID="txtPassword" CssClass="form-control" placeholder="Password" TextMode="Password" runat="server"></asp:TextBox>
                                    </div>

                                    <div class="form-group">
                                       <asp:Button ID="btnLogin" CssClass="btn btn-success btn-lg btn-block" runat="server" Text="Login" OnClick="btnLogin_Click" />
                                    </div>

                                    <div class="form-group">
                                        <a href="SignUp.aspx">
                                            <input type="button" class="btn btn-info btn-lg btn-block" value="Sign Up" />
                                        </a>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                    <a href="#"><< Back to Home screen</a>
                </div>
            </div>
        </div>
    </div>


        <!---design end--->
    </div>
    <div id="menu1" class="container tab-pane fade"><br/>
      <h3>Admin Login</h3>
      <p></p>
            <%--Admin design login Form--%>

        <div class="container">
        <div class="row">
            <div class="col-md-6 mx-auto">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="row">
                                <div class="col">
                                    <img width="150" src="Logoimg/admin-panel.png" />
                                    </center>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h3>Admin Login</h3>
                                </center>
                            </div>
                        </div>
                         <div class="row">
                            <div class="col">
                                <label>Admin ID</label>
                                <div class="form-group">
                                    <asp:TextBox ID="txtAdminID" CssClass="form-control" placeholder="Admin ID" runat="server"></asp:TextBox>
                                </div>

                                <label>Password</label>
                                <div class="form-group">
                                    <asp:TextBox ID="txtAdminPass" CssClass="form-control" placeholder="Password" TextMode="Password" runat="server"></asp:TextBox>
                                </div>

                                <div class="form-group">
                                    <asp:Button ID="btnAdminLogin" CssClass="btn btn-success btn-lg btn-block" runat="server" Text="Admin Login" OnClick="btnAdminLogin_Click" />
                                </div>

                                <div class="form-group">
                                    <a href="SignUp.aspx">
                                        <input type="button" class="btn btn-info btn-lg btn-block" value="Sign Up" />
                                    </a>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>

                <a href="#"><< Back to Home screen</a>
            </div>
        </div>
    </div>
</div>


    <!---Admin design end--->
    </div>
   

            </div>  
            <!---End Login Scren--->
        </div>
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
