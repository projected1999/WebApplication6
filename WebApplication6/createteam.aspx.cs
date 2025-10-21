using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication6
{
    public partial class CreateTeam : Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            string teamName = txtTeamName.Text.Trim();
            if (string.IsNullOrEmpty(teamName))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('⚠️ يرجى إدخال اسم الفريق');", true);
                return;
            }

            try
            {
                string conn = "Server=DESKTOP-H0AO7FD;Database=teams;Trusted_Connection=True;";
                using (SqlConnection con = new SqlConnection(conn))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand(
                        "INSERT INTO Teams (TeamName, CreatedDate) OUTPUT INSERTED.TeamID VALUES (@name, GETDATE())", con);
                    cmd.Parameters.AddWithValue("@name", teamName);
                    int teamID = (int)cmd.ExecuteScalar();

                    Session["TeamID"] = teamID;
                    Session["TeamName"] = teamName;
                    Response.Redirect("Players.aspx");
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('حدث خطأ في قاعدة البيانات:\\n{ex.Message}');", true);
            }
        }
    }
}
