<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin/AdminSite.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="LMS_ProjectTraining.Admin.AdminHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=DM+Sans:wght@400;500&display=swap');

        * { box-sizing: border-box; }
        .dash { font-family: 'DM Sans', sans-serif; padding: 0; margin: -20px; }

        .hero {
            background: linear-gradient(135deg, #1a3a5c 0%, #185FA5 60%, #378ADD 100%);
            color: #fff;
            padding: 2.5rem 2rem 2rem;
            border-radius: 0 0 2rem 2rem;
            position: relative;
            overflow: hidden;
        }
        .hero::before {
            content: '';
            position: absolute;
            top: -40px; right: -40px;
            width: 200px; height: 200px;
            border-radius: 50%;
            background: rgba(255,255,255,0.07);
        }
        .hero::after {
            content: '';
            position: absolute;
            bottom: -60px; left: 30%;
            width: 300px; height: 300px;
            border-radius: 50%;
            background: rgba(255,255,255,0.04);
        }
        .hero-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1.5rem;
        }
        .hero-badge {
            background: rgba(255,255,255,0.15);
            border: 1px solid rgba(255,255,255,0.25);
            border-radius: 2rem;
            padding: 4px 14px;
            font-size: 12px;
            font-weight: 500;
        }
        .hero-title {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 6px;
        }
        .hero-sub { font-size: 14px; opacity: 0.75; margin-bottom: 1.5rem; }

        .stats-row {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 10px;
            position: relative;
            z-index: 1;
        }
        .stat-card {
            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 12px;
            padding: 14px 12px;
        }
        .stat-num { font-size: 22px; font-weight: 500; margin-bottom: 2px; }
        .stat-label { font-size: 11px; opacity: 0.7; }
        .stat-change { font-size: 11px; margin-top: 4px; color: #9FE1CB; }

        .body { padding: 1.5rem 1rem; }
        .section-title {
            font-size: 13px;
            font-weight: 500;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            margin-bottom: 12px;
        }

        .quick-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin-bottom: 1.5rem;
        }
        .quick-card {
            background: #fff;
            border: 0.5px solid #e0e0e0;
            border-radius: 12px;
            padding: 14px;
            cursor: pointer;
            transition: border-color 0.15s;
            text-decoration: none;
            display: block;
        }
        .quick-card:hover { border-color: #bbb; text-decoration: none; }

        .qc-icon {
            width: 36px; height: 36px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 10px;
            font-size: 16px;
        }
        .qc-blue   { background: #E6F1FB; }
        .qc-teal   { background: #E1F5EE; }
        .qc-amber  { background: #FAEEDA; }
        .qc-coral  { background: #FAECE7; }
        .qc-green  { background: #EAF3DE; }
        .qc-purple { background: #EEEDFE; }

        .qc-title { font-size: 13px; font-weight: 500; color: #222; margin-bottom: 2px; }
        .qc-sub   { font-size: 11px; color: #888; }

        .activity-card {
            background: #fff;
            border: 0.5px solid #e0e0e0;
            border-radius: 12px;
            padding: 1rem;
        }
        .activity-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 0;
            border-bottom: 0.5px solid #f0f0f0;
        }
        .activity-item:last-child { border-bottom: none; padding-bottom: 0; }

        .act-dot { width: 8px; height: 8px; border-radius: 50%; flex-shrink: 0; }
        .act-blue  { background: #378ADD; }
        .act-green { background: #639922; }
        .act-amber { background: #BA7517; }

        .act-text { flex: 1; }
        .act-title { font-size: 13px; font-weight: 500; color: #222; }
        .act-time  { font-size: 11px; color: #888; }

        .act-badge { font-size: 11px; padding: 2px 8px; border-radius: 20px; }
        .badge-blue  { background: #E6F1FB; color: #185FA5; }
        .badge-green { background: #EAF3DE; color: #3B6D11; }
        .badge-amber { background: #FAEEDA; color: #854F0B; }

        @media (max-width: 768px) {
            .stats-row { grid-template-columns: repeat(2, 1fr); }
            .quick-grid { grid-template-columns: repeat(2, 1fr); }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="dash">

    <!-- HERO -->
    <div class="hero">
        <div class="hero-top">
            <span class="hero-badge">Admin Panel</span>
            <span style="font-size:12px; opacity:0.7;">XYZ Library</span>
        </div>
        <div class="hero-title">Welcome back, Admin</div>
        <div class="hero-sub">Here's what's happening in your library today.</div>

        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-num"><asp:Label ID="lblTotalBooks" runat="server" Text="0"></asp:Label></div>
                <div class="stat-label">Total Books</div>
                <div class="stat-change">In inventory</div>
            </div>
            <div class="stat-card">
                <div class="stat-num"><asp:Label ID="lblTotalMembers" runat="server" Text="0"></asp:Label></div>
                <div class="stat-label">Members</div>
                <div class="stat-change">Registered</div>
            </div>
            <div class="stat-card">
                <div class="stat-num"><asp:Label ID="lblIssuedBooks" runat="server" Text="0"></asp:Label></div>
                <div class="stat-label">Issued Books</div>
                <div class="stat-change">Active now</div>
            </div>
            <div class="stat-card">
                <div class="stat-num">Rs.<asp:Label ID="lblFines" runat="server" Text="0"></asp:Label></div>
                <div class="stat-label">Fines Collected</div>
                <div class="stat-change">This month</div>
            </div>
        </div>
    </div>

    <!-- BODY -->
    <div class="body">

        <!-- QUICK ACTIONS -->
        <div class="section-title">Quick Actions</div>
        <div class="quick-grid">
<a class="quick-card" href="UpdateMemberDetails.aspx">
    <div class="qc-icon qc-blue">👤</div>
                <div class="qc-title">Add Member</div>
                <div class="qc-sub">Register new member</div>
            </a>
            <a class="quick-card" href="AdminBookInventory.aspx">
                <div class="qc-icon qc-teal">📚</div>
                <div class="qc-title">Add Book</div>
                <div class="qc-sub">Update inventory</div>
            </a>
            <a class="quick-card" href="bookIssueReturn.aspx">
                <div class="qc-icon qc-amber">📋</div>
                <div class="qc-title">Issue Book</div>
                <div class="qc-sub">Issue / Return</div>
            </a>
            <a class="quick-card" href="BookFineEntry.aspx">
                <div class="qc-icon qc-coral">💳</div>
                <div class="qc-title">Collect Fine</div>
                <div class="qc-sub">Process payment</div>
            </a>
            <a class="quick-card" href="Addauthor.aspx">
                <div class="qc-icon qc-green">✍️</div>
                <div class="qc-title">Add Author</div>
                <div class="qc-sub">Manage authors</div>
            </a>
            <a class="quick-card" href="Add_publisher.aspx">
                <div class="qc-icon qc-purple">🏢</div>
                <div class="qc-title">Publisher</div>
                <div class="qc-sub">Manage publishers</div>
            </a>
        </div>

        <!-- RECENT ACTIVITY -->
        <div class="section-title">Recent Activity</div>
        <div class="activity-card">
            <div class="activity-item">
                <div class="act-dot act-blue"></div>
                <div class="act-text">
                    <div class="act-title">Total Members Registered</div>
                    <div class="act-time">All time</div>
                </div>
                <span class="act-badge badge-blue"><asp:Label ID="lblActivityMembers" runat="server" Text="0"></asp:Label> Members</span>
            </div>
            <div class="activity-item">
                <div class="act-dot act-green"></div>
                <div class="act-text">
                    <div class="act-title">Books Currently Issued</div>
                    <div class="act-time">Active loans</div>
                </div>
                <span class="act-badge badge-green"><asp:Label ID="lblActivityIssued" runat="server" Text="0"></asp:Label> Books</span>
            </div>
            <div class="activity-item">
                <div class="act-dot act-amber"></div>
                <div class="act-text">
                    <div class="act-title">Total Fines Collected</div>
                    <div class="act-time">This month</div>
                </div>
                <span class="act-badge badge-amber">₹<asp:Label ID="lblActivityFines" runat="server" Text="0"></asp:Label></span>
            </div>
        </div>

    </div>
</div>
</asp:Content>