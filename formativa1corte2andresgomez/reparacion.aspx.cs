using System;
using System.Web.UI;

namespace formativa1corte2andresgomez
{
    public partial class Reparacion : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnMostrar_Click(object sender, EventArgs e)
        {
            GridView1.Visible = !GridView1.Visible;

            if (GridView1.Visible)
            {
                btnMostrar.Text = "Ocultar reparaciones";
                GridView1.DataBind();
            }
            else
            {
                btnMostrar.Text = "Mostrar reparaciones";
            }
        }
    }
}