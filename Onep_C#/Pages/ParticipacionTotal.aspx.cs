using System;
using System.Data;
using System.Web;
using MySql.Data.MySqlClient;
using System.Configuration;

namespace Onep_C_.Pages
{
    public partial class ParticipacionTotal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
                CargarDatos();
        }

        private void CargarDatos()
        {
            string id = Request.QueryString["id"] ?? "Nacional";
            int inicio = (id.Equals("Nacional", StringComparison.OrdinalIgnoreCase)) ? 1 : 2;
            int fin = 100;

            litAmbito.Text = "Ámbito : " + id;
            DataTable dt = EjecutarSp(inicio, fin);

            if (!dt.Columns.Contains("NextUrl"))
                dt.Columns.Add("NextUrl", typeof(string));

            foreach (DataRow fila in dt.Rows)
            {
                string dpd = fila[0].ToString();
                fila["NextUrl"] = "ParticipacionTotal.aspx?id=" + id + "/" + dpd;
            }

            rpResultados.DataSource = dt;
            rpResultados.DataBind();
        }

        private DataTable EjecutarSp(int inicio, int fin)
        {
            string cs = ConfigurationManager.ConnectionStrings["onpeDb"].ConnectionString;
            DataTable dt = new DataTable();

            using (var con = new MySqlConnection(cs))
            using (var cmd = new MySqlCommand("sp_getVotos", con))
            using (var da = new MySqlDataAdapter(cmd))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("_inicio", inicio);
                cmd.Parameters.AddWithValue("_fin", fin);

                con.Open();
                da.Fill(dt);
            }

            return dt;
        }
    }
}
