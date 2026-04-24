using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace formativa1corte2andresgomez
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var nav = Master.FindControl("navbarPrincipal");
            if (nav != null)
            {
                nav.Visible = false;
            }
        }
    }
}