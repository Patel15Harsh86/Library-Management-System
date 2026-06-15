<%@ Page Title="User Home Page" Language="C#" MasterPageFile="~/UserScreen/User.Master" AutoEventWireup="true" CodeBehind="UserHome.aspx.cs" Inherits="LMS_ProjectTraining.UserScreen.UserHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <meta charset="UTF-8" /> 
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=DM+Sans:wght@400;500&display=swap');

        * { box-sizing: border-box; }
        .udash { font-family: 'DM Sans', sans-serif; padding: 0; margin: -20px; }

        .uhero {
            background: linear-gradient(135deg, #0f4c35 0%, #1D9E75 60%, #5DCAA5 100%);
            color: #fff;
            padding: 2.5rem 2rem 2rem;
            border-radius: 0 0 2rem 2rem;
            position: relative;
            overflow: hidden;
        }
        .uhero::before {
            content: '';
            position: absolute;
            top: -40px; right: -40px;
            width: 200px; height: 200px;
            border-radius: 50%;
            background: rgba(255,255,255,0.07);
        }
        .uhero::after {
            content: '';
            position: absolute;
            bottom: -60px; left: 30%;
            width: 300px; height: 300px;
            border-radius: 50%;
            background: rgba(255,255,255,0.04);
        }
        .uhero-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1.5rem;
        }
        .uhero-badge {
            background: rgba(255,255,255,0.15);
            border: 1px solid rgba(255,255,255,0.25);
            border-radius: 2rem;
            padding: 4px 14px;
            font-size: 12px;
            font-weight: 500;
        }
        .uhero-title {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 6px;
        }
        .uhero-sub { font-size: 14px; opacity: 0.75; margin-bottom: 1.5rem; }

        .ustats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            position: relative;
            z-index: 1;
        }
        .ustat-card {
            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 12px;
            padding: 14px 12px;
        }
        .ustat-num { font-size: 22px; font-weight: 500; margin-bottom: 2px; }
        .ustat-label { font-size: 11px; opacity: 0.7; }
        .ustat-change { font-size: 11px; margin-top: 4px; color: #9FE1CB; }

        .ubody { padding: 1.5rem 1rem; }
        .usection-title {
            font-size: 13px;
            font-weight: 500;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            margin-bottom: 12px;
        }

        .uquick-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 10px;
            margin-bottom: 1.5rem;
        }
        .uquick-card {
            background: #fff;
            border: 0.5px solid #e0e0e0;
            border-radius: 12px;
            padding: 14px;
            cursor: pointer;
            transition: border-color 0.15s;
            text-decoration: none;
            display: block;
        }
        .uquick-card:hover { border-color: #bbb; text-decoration: none; }

        .uqc-icon {
            width: 36px; height: 36px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 10px;
            font-size: 16px;
        }
        .uqc-teal   { background: #E1F5EE; }
        .uqc-blue   { background: #E6F1FB; }
        .uqc-amber  { background: #FAEEDA; }
        .uqc-coral  { background: #FAECE7; }

        .uqc-title { font-size: 13px; font-weight: 500; color: #222; margin-bottom: 2px; }
        .uqc-sub   { font-size: 11px; color: #888; }

        .uinfo-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 12px;
            margin-bottom: 1.5rem;
        }
        .uinfo-card {
            background: #fff;
            border: 0.5px solid #e0e0e0;
            border-radius: 12px;
            padding: 1rem;
        }
        .uinfo-title {
            font-size: 13px;
            font-weight: 500;
            color: #222;
            margin-bottom: 12px;
            padding-bottom: 8px;
            border-bottom: 0.5px solid #f0f0f0;
        }
        .uinfo-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 6px 0;
            font-size: 13px;
            border-bottom: 0.5px solid #f9f9f9;
        }
        .uinfo-row:last-child { border-bottom: none; }
        .uinfo-label { color: #888; }
        .uinfo-value { font-weight: 500; color: #222; }

        .utip-card {
            background: #E1F5EE;
            border: 0.5px solid #9FE1CB;
            border-radius: 12px;
            padding: 1rem 1.25rem;
            margin-bottom: 1.5rem;
        }
        .utip-title { font-size: 13px; font-weight: 500; color: #0f4c35; margin-bottom: 6px; }
        .utip-text  { font-size: 12px; color: #1D9E75; line-height: 1.6; }

        @media (max-width: 768px) {
            .ustats-row  { grid-template-columns: repeat(2, 1fr); }
            .uquick-grid { grid-template-columns: repeat(2, 1fr); }
            .uinfo-grid  { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="udash">

    <!-- HERO -->
    <div class="uhero">
        <div class="uhero-top">
            <span class="uhero-badge">Member Portal</span>
            <span style="font-size:12px; opacity:0.7;">XYZ Library</span>
        </div>
        <div class="uhero-title">
            Welcome, <asp:Label ID="lblUsername" runat="server" Text="Member"></asp:Label>!
        </div>
        <div class="uhero-sub">Explore books, track your issues and manage your profile.</div>

        <div class="ustats-row">
            <div class="ustat-card">
                <div class="ustat-num"><asp:Label ID="lblIssuedCount" runat="server" Text="0"></asp:Label></div>
                <div class="ustat-label">Books Issued</div>
                <div class="ustat-change">Currently active</div>
            </div>
            <div class="ustat-card">
                <div class="ustat-num"><asp:Label ID="lblOverdueCount" runat="server" Text="0"></asp:Label></div>
                <div class="ustat-label">Overdue Books</div>
                <div class="ustat-change">Return soon!</div>
            </div>
            <div class="ustat-card">
<div class="ustat-num"><asp:Label ID="lblFineAmount" runat="server" Text="0"></asp:Label> Rs.</div>                <div class="ustat-change">All time</div>
            </div>
        </div>
    </div>

    <!-- BODY -->
    <div class="ubody">

        <!-- QUICK ACTIONS -->
        <div class="usection-title">Quick Actions</div>
        <div class="uquick-grid">
            <a class="uquick-card" href="uViewBook.aspx">
                <div class="uqc-icon uqc-teal">📚</div>
                <div class="uqc-title">View Books</div>
                <div class="uqc-sub">Browse library</div>
            </a>
            <a class="uquick-card" href="userprofile.aspx">
                <div class="uqc-icon uqc-blue">👤</div>
                <div class="uqc-title">My Profile</div>
                <div class="uqc-sub">View & edit</div>
            </a>
            <a class="uquick-card" href="uReport.aspx">
                <div class="uqc-icon uqc-amber">📋</div>
                <div class="uqc-title">My Books</div>
                <div class="uqc-sub">Issued books</div>
            </a>
            <a class="uquick-card" href="uPayment.aspx">
                <div class="uqc-icon uqc-coral">💳</div>
                <div class="uqc-title">My Fines</div>
                <div class="uqc-sub">Payment history</div>
            </a>
        </div>

        <!-- TIP -->
        <div class="utip-card">
            <div class="utip-title">📌 Library Reminder</div>
            <div class="utip-text">
                Books must be returned within 10 days of issue. Fine of Rs.0.5/day for first 5 days,
                Rs.1/day up to 10 days, Rs.1.5/day up to 30 days, and Rs.2/day after that.
                Please return books on time to avoid fines!
            </div>
        </div>

        <!-- INFO CARDS -->
        <div class="usection-title">My Info</div>
        <div class="uinfo-grid">
            <div class="uinfo-card">
                <div class="uinfo-title">👤 Profile Details</div>
                <div class="uinfo-row">
                    <span class="uinfo-label">Member ID</span>
                    <span class="uinfo-value"><asp:Label ID="lblMemberID" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="uinfo-row">
                    <span class="uinfo-label">Full Name</span>
                    <span class="uinfo-value"><asp:Label ID="lblFullName" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="uinfo-row">
                    <span class="uinfo-label">Email</span>
                    <span class="uinfo-value"><asp:Label ID="lblEmail" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="uinfo-row">
                    <span class="uinfo-label">City</span>
                    <span class="uinfo-value"><asp:Label ID="lblCity" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="uinfo-row">
                    <span class="uinfo-label">Account Status</span>
                    <span class="uinfo-value"><asp:Label ID="lblAccStatus" runat="server" Text="-"></asp:Label></span>
                </div>
            </div>

            <div class="uinfo-card">
                <div class="uinfo-title">📚 Library Stats</div>
                <div class="uinfo-row">
                    <span class="uinfo-label">Books Issued</span>
                    <span class="uinfo-value"><asp:Label ID="lblStatIssued" runat="server" Text="0"></asp:Label></span>
                </div>
                <div class="uinfo-row">
                    <span class="uinfo-label">Overdue Books</span>
                    <span class="uinfo-value" style="color:#dc3545;">
                        <asp:Label ID="lblStatOverdue" runat="server" Text="0"></asp:Label>
                    </span>
                </div>
                <div class="uinfo-row">
                    <span class="uinfo-label">Fine Paid</span>
<span class="uinfo-value"><asp:Label ID="lblStatFine" runat="server" Text="0"></asp:Label> Rs.</span>                <div class="uinfo-row">
                    <span class="uinfo-label">Member Since</span>
                    <span class="uinfo-value"><asp:Label ID="lblMemberSince" runat="server" Text="-"></asp:Label></span>
                </div>
            </div>
        </div>

    </div>
</div>
</asp:Content>