<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Success.aspx.cs" Inherits="WebApplication6.Success" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="UTF-8" />
    <title>تم التسجيل بنجاح ✅ - كلية تقنيات الحاسوب بنغازي</title>
    <link rel="icon" href="https://cctben.edu.ly/wp-content/uploads/2020/12/cctben.edu_.ly_.png" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Cairo:wght@600;700&display=swap');
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Cairo', sans-serif;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #00416A, #E65C00);
            overflow: hidden;
            color: #fff;
        }

        .container {
            text-align: center;
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(20px);
            padding: 60px 40px;
            border-radius: 25px;
            box-shadow: 0 0 40px rgba(0,0,0,0.3);
            animation: fadeIn 1.2s ease;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(30px);}
            to {opacity: 1; transform: translateY(0);}
        }

        .logo {
            width: 140px;
            margin-bottom: 25px;
            animation: pulse 3s infinite;
        }

        @keyframes pulse {
            0%,100% { filter: drop-shadow(0 0 0px #fff); }
            50% { filter: drop-shadow(0 0 20px #00c6ff); }
        }

        h1 {
            font-size: 32px;
            margin-bottom: 15px;
            background: linear-gradient(90deg, #ffe8c8, #ffffff);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        p {
            font-size: 18px;
            color: rgba(255,255,255,0.9);
            margin-bottom: 40px;
        }

        .btn {
            background: linear-gradient(90deg, #00c6ff, #0072ff);
            color: white;
            border: none;
            border-radius: 12px;
            padding: 12px 30px;
            font-size: 18px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover {
            transform: scale(1.05);
            background: linear-gradient(90deg, #0072ff, #00c6ff);
            box-shadow: 0 0 10px #00c6ff;
        }

        /* ✅ علامة النجاح المتحركة */
        .checkmark {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            display: inline-block;
            border: 5px solid #00c6ff;
            position: relative;
            animation: pop 0.5s ease forwards;
        }

        .checkmark::after {
            content: "";
            position: absolute;
            left: 26px;
            top: 40px;
            width: 25px;
            height: 50px;
            border-right: 5px solid #fff;
            border-bottom: 5px solid #fff;
            transform: rotate(45deg);
            opacity: 0;
            animation: draw 0.6s ease 0.4s forwards;
        }

        @keyframes pop {
            from { transform: scale(0); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        @keyframes draw {
            from { opacity: 0; transform: scale(0.5) rotate(45deg); }
            to { opacity: 1; transform: scale(1) rotate(45deg); }
        }

        footer {
            position: absolute;
            bottom: 15px;
            width: 100%;
            text-align: center;
            font-size: 14px;
            color: rgba(255,255,255,0.8);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <img src="https://cctben.edu.ly/wp-content/uploads/2020/12/cctben.edu_.ly_.png" alt="شعار الكلية" class="logo" />
            <div class="checkmark"></div>
            <h1>🎉 تم تسجيل الفريق بنجاح!</h1>
            <p>تم حفظ جميع بيانات الفريق واللاعبين بنجاح ✅<br>كلية تقنيات الحاسوب - بنغازي تتمنى لكم التوفيق!</p>
            <asp:Button ID="btnBack" runat="server" Text="🏠 العودة إلى الرئيسية" CssClass="btn" OnClick="btnBack_Click" />
        </div>
    </form>

    <footer>تصميم وتنفيذ: معتز عبدالله © كلية تقنيات الحاسوب - بنغازي 2025</footer>
</body>
</html>
