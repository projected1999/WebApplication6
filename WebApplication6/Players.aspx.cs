using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication6
{
    public partial class Players : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["TeamName"] != null)
                    lblTeamName.Text = "اسم الفريق: " + Session["TeamName"].ToString();
                else
                    Response.Redirect("CreateTeam.aspx");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Session["TeamID"] == null)
            {
                Response.Redirect("CreateTeam.aspx");
                return;
            }

            int teamID = Convert.ToInt32(Session["TeamID"]);
            string connectionString = "Server=DESKTOP-H0AO7FD;Database=teams;Trusted_Connection=True;";

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    string captainIndex = Request.Form["captain"];
                    if (string.IsNullOrEmpty(captainIndex))
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('⚠️ يرجى اختيار الكابتن.');", true);
                        return;
                    }

                    int captainIdx = int.Parse(captainIndex);
                    int captainPlayerID = 0;

                    var ids = new System.Collections.Generic.HashSet<string>();
                    var phones = new System.Collections.Generic.HashSet<string>();

                    for (int i = 1; i <= 6; i++)
                    {
                        string name = Request.Form["FullName" + i]?.Trim();
                        string sid = Request.Form["StudentID" + i]?.Trim();
                        string phone = Request.Form["Phone" + i]?.Trim();

                        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(sid) || string.IsNullOrEmpty(phone))
                        {
                            ClientScript.RegisterStartupScript(this.GetType(), "alert",
                                "alert('⚠️ جميع الحقول مطلوبة، يرجى إكمال بيانات كل لاعب.');", true);
                            return;
                        }

                        if (!ids.Add(sid))
                        {
                            ClientScript.RegisterStartupScript(this.GetType(), "alert",
                                $"alert('⚠️ رقم القيد {sid} مكرر، يرجى التحقق.');", true);
                            return;
                        }

                        if (!phones.Add(phone))
                        {
                            ClientScript.RegisterStartupScript(this.GetType(), "alert",
                                $"alert('⚠️ رقم الهاتف {phone} مكرر، يرجى التحقق.');", true);
                            return;
                        }
                    }

                    // ✅ إذا تم التحقق بنجاح — نبدأ الحفظ
                    for (int i = 1; i <= 6; i++)
                    {
                        string name = Request.Form["FullName" + i];
                        string sid = Request.Form["StudentID" + i];
                        string phone = Request.Form["Phone" + i];

                        string query = "INSERT INTO Players (FullName, StudentID, PhoneNumber, IsCaptain, TeamID) OUTPUT INSERTED.PlayerID VALUES (@n,@s,@p,@c,@t)";
                        SqlCommand cmd = new SqlCommand(query, con);
                        cmd.Parameters.AddWithValue("@n", name);
                        cmd.Parameters.AddWithValue("@s", sid);
                        cmd.Parameters.AddWithValue("@p", phone);
                        cmd.Parameters.AddWithValue("@c", (i == captainIdx));
                        cmd.Parameters.AddWithValue("@t", teamID);
                        int playerID = (int)cmd.ExecuteScalar();

                        if (i == captainIdx)
                            captainPlayerID = playerID;
                    }

                    // تعيين الكابتن
                    SqlCommand update = new SqlCommand("UPDATE Teams SET CaptainID=@cid WHERE TeamID=@tid", con);
                    update.Parameters.AddWithValue("@cid", captainPlayerID);
                    update.Parameters.AddWithValue("@tid", teamID);
                    update.ExecuteNonQuery();

                    // ✅ انتقال مباشر إلى صفحة النجاح
                    Response.Redirect("Success.aspx");
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('حدث خطأ أثناء حفظ البيانات:\\n{ex.Message}');", true);
            }
        }
    }
}
