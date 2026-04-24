using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace formativa1corte2andresgomez
{
    public partial class Electrodomestico : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnMostrar_Click(object sender, EventArgs e)
        {
            GridView1.Visible = !GridView1.Visible;
        }

        protected void ddlCliente_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddl = (DropDownList)sender;
            ListViewItem item = (ListViewItem)ddl.NamingContainer;
            TextBox txtNombre = (TextBox)item.FindControl("txtNombreCliente");

            string idCliente = ddl.SelectedValue;

            using (SqlConnection con = new SqlConnection(
                System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString))
            {
                con.Open();

                string query = "SELECT nombre + ' ' + apellido FROM clientes WHERE Id_clientes = @id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", idCliente);

                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    txtNombre.Text = result.ToString();
                }
            }
        }
    }
}