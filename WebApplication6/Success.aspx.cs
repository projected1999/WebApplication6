using System;
using System.Web.UI;

namespace WebApplication6
{
    public partial class Success : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("CreateTeam.aspx");
        }
    }
}
