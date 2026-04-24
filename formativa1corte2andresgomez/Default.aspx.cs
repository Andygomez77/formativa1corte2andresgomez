using System;
using System.Web.UI;

namespace formativa1corte2andresgomez
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnMostrar_Click(object sender, EventArgs e)
        {
            GridView1.Visible = !GridView1.Visible;

            if (GridView1.Visible)
            {
                btnMostrar.Text = "Ocultar clientes";
                GridView1.DataBind();
            }
            else
            {
                btnMostrar.Text = "Mostrar clientes";
            }
        }

        protected void SqlDataSource1_Inserted(object sender, System.Web.UI.WebControls.SqlDataSourceStatusEventArgs e)
        {
            lblMensaje.Text = "Cliente registrado correctamente.";
            GridView1.DataBind();
        }

        protected void SqlDataSource1_Updated(object sender, System.Web.UI.WebControls.SqlDataSourceStatusEventArgs e)
        {
            lblMensaje.Text = "Cliente actualizado correctamente.";
            GridView1.DataBind();
        }

        protected void SqlDataSource1_Deleted(object sender, System.Web.UI.WebControls.SqlDataSourceStatusEventArgs e)
        {
            lblMensaje.Text = "Cliente eliminado correctamente.";
            GridView1.DataBind();
        }

        protected void ListView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}