<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="LMS_ProjectTraining._default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row">
            <div id="demo" class="carousel slide" data-ride="carousel">
                
                <!-- Indicators -->
                <ul class="carousel-indicators">
                    <li data-target="#demo" data-slide-to="0" class="active"></li>
                    <li data-target="#demo" data-slide-to="1"></li>
                    <li data-target="#demo" data-slide-to="2"></li>
                </ul>

                <!-- The slideshow -->
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <img src="SlideImg/lib2.jpeg" alt="Los Angeles" width="1000px" height="575px" />
                    </div>
                    <div class="carousel-item">
                        <img src="SlideImg/lib3.png" alt="Chicago" width="1000px" height="575px" />
                    </div>
                    <div class="carousel-item">
                        <img src="SlideImg/lib4.jpg" alt="New York" width="1000px" height="575px" />
                    </div>
                </div>

                <!-- Left and right controls -->
                <a class="carousel-control-prev" href="#demo" data-slide="prev">
                    <span class="carousel-control-prev-icon"></span>
                </a>
                <a class="carousel-control-next" href="#demo" data-slide="next">
                    <span class="carousel-control-next-icon"></span>
                </a>

            </div>
        </div>

        <div class="row">
              <div id="demo" class="carousel slide" data-ride="carousel">
                <ul class="carousel-indicators">
                    <li data-target="#demo" data-slide-to="0" class="active"></li>
                    <li data-target="#demo" data-slide-to="1"></li>
                    <li data-target="#demo" data-slide-to="2"></li>
                </ul>

                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <img src="SlideImg/lms1.png" alt="First Slide" width="1000" height="575" />
                    </div>
                    <div class="carousel-item">
                        <img src="SlideImg/lms2.jpeg" alt="Second Slide" width="1000" height="575" />
                    </div>
                    <div class="carousel-item">
                        <img src="SlideImg/lms3.jpeg" alt="Third Slide" width="1000" height="575" />
                    </div>
                </div>

                <a class="carousel-control-prev" href="#demo" data-slide="prev">
                    <span class="carousel-control-prev-icon"></span>
                </a>
                <a class="carousel-control-next" href="#demo" data-slide="next">
                    <span class="carousel-control-next-icon"></span>
                </a>
            </div>
        </div>

        <br />

        <div class="row">
            <div class="col-sm-12">
                <h2>TITLE HEADING</h2>
                <h5>Title description, Dec 7, 2017</h5>
                <div class="fakeimg">Fake Image</div>
                <p>Some text..</p>
                <p>Sunt in culpa qui officia deserunt mollit anim id est laborum consectetur adipiscing elit, sed do eiusmod tempor.</p>

                <br />
<h2>TITLE HEADING</h2>
<h5>Title description, Sep 2, 2017</h5>
<div class="fakeimg">Fake Image</div>
<p>Some text..</p>
<p>Sunt in culpa qui officia deserunt mollit anim id est laborum consectetur adipiscing elit, sed do eiusmod tempor.</p>

<div class="row">
    <div class="col-sm-4">
        <div class="panel panel-default">
            <div class="panel-heading">BLACK FRIDAY DEAL</div>
            <div class="panel-body">
                <img src="https://via.placeholder.com/250x150.png?text=IMAGE"
                     class="img-responsive"
                     style="width:100%;"
                     alt="IMAGE" />
            </div>
            <div class="panel-footer">Buy 50 mobiles and get a gift card</div>
        </div>
    </div>

    <div class="col-sm-4">
        <div class="panel panel-default">
            <div class="panel-heading">BLACK FRIDAY DEAL</div>
            <div class="panel-body">
                <img src="https://via.placeholder.com/250x150.png?text=IMAGE"
                     class="img-responsive"
                     style="width:100%;"
                     alt="IMAGE" />
            </div>
            <div class="panel-footer">Buy 50 mobiles and get a gift card</div>
        </div>
    </div>

    <div class="col-sm-4">
        <div class="panel panel-default">
            <div class="panel-heading">BLACK FRIDAY DEAL</div>
            <div class="panel-body">
                <img src="https://via.placeholder.com/250x150.png?text=IMAGE"
                     class="img-responsive"
                     style="width:100%;"
                     alt="IMAGE" />
            </div>
            <div class="panel-footer">Buy 50 mobiles and get a gift card</div>
        </div>
    </div>
</div>

</asp:Content>