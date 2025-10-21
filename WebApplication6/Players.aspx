<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Players.aspx.cs" Inherits="WebApplication6.Players" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="UTF-8" />
    <title>تسجيل لاعبي الفريق - كلية تقنيات الحاسوب بنغازي</title>
    <link rel="icon" href="https://cctben.edu.ly/wp-content/uploads/2020/12/cctben.edu_.ly_.png" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Cairo:wght@500;700&display=swap');
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Cairo', sans-serif;
            background: linear-gradient(135deg, #00416A, #E65C00);
            color: white;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding-top: 50px;
        }
        .container {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(15px);
            border-radius: 25px;
            padding: 40px;
            width: 80%;
            max-width: 900px;
            box-shadow: 0 0 35px rgba(0,0,0,0.3);
            animation: fadeIn 1s ease;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        h1 {
            text-align: center;
            margin-bottom: 10px;
            font-size: 26px;
            color: #fff;
        }
        h2 {
            text-align: center;
            font-size: 18px;
            color: #ffe8c8;
            margin-bottom: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            text-align: center;
        }
        th {
            background: rgba(0,0,0,0.2);
            border-radius: 10px;
        }
        input[type=text] {
            width: 90%;
            padding: 8px;
            border-radius: 10px;
            border: none;
            outline: none;
            background: rgba(255,255,255,0.2);
            color: white;
            text-align: center;
            transition: 0.3s;
        }
        input[type=text]:focus { background: rgba(255,255,255,0.3); }
        input::placeholder { color: rgba(255,255,255,0.7); }
        .captain {
            transform: scale(1.3);
            accent-color: #00c6ff;
            cursor: pointer;
        }
        .btn {
            display: block;
            margin: 30px auto 0 auto;
            padding: 12px 30px;
            border-radius: 10px;
            background: linear-gradient(90deg, #00c6ff, #0072ff);
            color: white;
            font-weight: bold;
            border: none;
            cursor: pointer;
            transition: 0.3s;
            font-size: 17px;
        }
        .btn:hover {
            transform: scale(1.05);
            background: linear-gradient(90deg, #0072ff, #00c6ff);
            box-shadow: 0 0 10px #00c6ff;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="container" onsubmit="return validateForm()">
        <h1>🧾 تسجيل لاعبي الفريق</h1>
        <h2><asp:Label ID="lblTeamName" runat="server" Text=""></asp:Label></h2>

        <table>
            <thead>
                <tr>
                    <th>اسم اللاعب</th>
                    <th>رقم القيد</th>
                    <th>رقم الهاتف</th>
                    <th>الكابتن</th>
                </tr>
            </thead>
            <tbody id="playersBody"></tbody>
        </table>

        <asp:Button ID="btnSave" runat="server" CssClass="btn" Text="💾 حفظ الفريق" OnClick="btnSave_Click" />
    </form>

    <script>
        // إنشاء 6 صفوف للاعبين
        const playersBody = document.getElementById("playersBody");
        for (let i = 1; i <= 6; i++) {
            playersBody.innerHTML += `
                <tr>
                    <td><input type="text" name="FullName${i}" placeholder="اسم اللاعب ${i}" required></td>
                    <td><input type="text" name="StudentID${i}" placeholder="رقم القيد" required></td>
                    <td><input type="text" name="Phone${i}" placeholder="رقم الهاتف" required></td>
                    <td><input type="radio" name="captain" value="${i}" class="captain"></td>
                </tr>`;
        }

        // دالة التحقق قبل الإرسال
        function validateForm() {
            const names = [];
            const ids = [];
            const phones = [];

            for (let i = 1; i <= 6; i++) {
                const name = document.querySelector(`[name='FullName${i}']`).value.trim();
                const sid = document.querySelector(`[name='StudentID${i}']`).value.trim();
                const phone = document.querySelector(`[name='Phone${i}']`).value.trim();

                if (name === "" || sid === "" || phone === "") {
                    alert("⚠️ لا يمكن ترك أي حقل فارغ، تأكد من إدخال جميع البيانات للاعبين.");
                    return false;
                }

                if (ids.includes(sid)) {
                    alert(`⚠️ رقم القيد ${sid} مكرر، يرجى التأكد من الأرقام.`);
                    return false;
                }
                if (phones.includes(phone)) {
                    alert(`⚠️ رقم الهاتف ${phone} مكرر، يرجى التأكد من الأرقام.`);
                    return false;
                }

                ids.push(sid);
                phones.push(phone);
                names.push(name);
            }

            const captain = document.querySelector("input[name='captain']:checked");
            if (!captain) {
                alert("⚠️ يرجى تحديد الكابتن قبل الحفظ.");
                return false;
            }

            return true;
        }
    </script>
</body>
</html>
