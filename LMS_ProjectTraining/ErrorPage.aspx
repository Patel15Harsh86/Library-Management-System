<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ErrorPage.aspx.cs" Inherits="LMS_ProjectTraining.ErrorPage" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>404 - Page Not Found</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            text-align: center;
        }

        .error-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        .error-image {
            width: 320px;
            max-width: 90vw;
            margin-bottom: 20px;
        }

        .error-title {
            font-size: 26px;
            font-weight: 600;
            color: #222222;
            margin-bottom: 8px;
        }

        .error-subtitle {
            font-size: 14px;
            color: #888888;
            margin-bottom: 28px;
        }

        .btn-home {
            display: inline-block;
            background-color: #28a745;
            color: #ffffff;
            text-decoration: none;
            padding: 10px 28px;
            border-radius: 5px;
            font-size: 14px;
            font-weight: 500;
            transition: background-color 0.2s ease;
        }

        .btn-home:hover {
            background-color: #218838;
            color: #ffffff;
            text-decoration: none;
        }

        .error-label {
            margin-top: 16px;
            font-size: 14px;
            color: red;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="error-container">

            <a href="default.aspx">
                <img class="error-image" src="Logoimg/CodePen-404-Page.gif" alt="404 - Page Not Found" />
            </a>

            <h1 class="error-title">Look like you're lost</h1>
            <p class="error-subtitle">the page you are looking for is not available!</p>

            <a href="default.aspx" class="btn-home">Go to Home</a>

            <div class="error-label">
                <asp:Label ID="errorDesp" runat="server" Text=" " ForeColor="Red"></asp:Label>
            </div>

        </div>
    </form>
</body>
</html>