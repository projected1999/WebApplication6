<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CreateTeam.aspx.cs" Inherits="WebApplication6.CreateTeam" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>تسجيل فريق - كلية تقنيات الحاسوب بنغازي</title>
    <link rel="icon" href="https://cctben.edu.ly/wp-content/uploads/2020/12/cctben.edu_.ly_.png" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Cairo:wght@500;700&display=swap');
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Cairo', sans-serif;
            background: linear-gradient(135deg, #00416A, #E65C00);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
            color: white;
        }
        .container {
            background: rgba(255,255,255,0.12);
            backdrop-filter: blur(15px);
            border-radius: 25px;
            padding: 40px 25px;
            width: 100%;
            max-width: 420px;
            text-align: center;
            box-shadow: 0 0 35px rgba(0,0,0,0.3);
            animation: fadeIn 1s ease;
        }
        @keyframes fadeIn { from {opacity:0; transform:translateY(20px);} to {opacity:1; transform:translateY(0);} }

        .logo { width: 120px; margin-bottom: 20px; animation: pulse 3s infinite; }
        @keyframes pulse { 0%,100%{filter:drop-shadow(0 0 0px #fff);} 50%{filter:drop-shadow(0 0 15px #00c6ff);} }

        h1 { font-size: 22px; margin-bottom: 10px; }
        p { color: rgba(255,255,255,0.8); margin-bottom: 25px; font-size: 15px; }
        .txtInput {
            width: 100%; padding: 12px; border: none; border-radius: 10px;
            background: rgba(255,255,255,0.2); color: white; font-size: 16px;
            text-align: center; outline: none;
        }
        .txtInput::placeholder { color: rgba(255,255,255,0.7); }
        .btn {
            margin-top: 25px; padding: 12px; border: none; border-radius: 10px;
            background: linear-gradient(90deg, #00c6ff, #0072ff);
            color: white; font-weight: bold; cursor: pointer; font-size: 17px;
            width: 100%; transition: 0.3s;
        }
        .btn:hover { transform: scale(1.05); box-shadow: 0 0 10px #00c6ff; }

        footer {
            text-align: center; margin-top: 20px;
            font-size: 13px; color: rgba(255,255,255,0.8);
        }

        @media (max-width:600px){
            .container {padding: 30px 20px;}
            h1 {font-size: 20px;}
            .logo {width: 100px;}
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="container">
        <img src="https://cctben.edu.ly/wp-content/uploads/2020/12/cctben.edu_.ly_.png" class="logo" alt="شعار الكلية" />
        <h1>📋 نظام تسجيل الفرق الطلابية</h1>
        <p>يرجى إدخال اسم الفريق للبدء في التسجيل</p>
        <asp:TextBox ID="txtTeamName" runat="server" CssClass="txtInput" placeholder="اسم الفريق"></asp:TextBox>
        <asp:Button ID="btnCreate" runat="server" CssClass="btn" Text="التالي ➜" OnClick="btnCreate_Click" />
        <footer>تصميم وتنفيذ: معتز عبدالله © كلية تقنيات الحاسوب - بنغازي 2025</footer>
    </form>
</body>
</html>
