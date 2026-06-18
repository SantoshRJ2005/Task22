using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace emp
{

    public partial class adminGridview : System.Web.UI.Page
    {
        String connString = "Data Source=.;Initial Catalog=SANTOHS_IT;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                fetchAdmin();
        }

        public void FetchManagers()
        {

        }

        public void AddEmp()
        {

        }



        protected void Button1_Click(object sender, EventArgs e)
        {
            string query = $@"sp_insertAdmin '{TextBox1.Text}','{DropDownList1.SelectedItem.Text}'";
            SqlConnection conn = new SqlConnection(connString);
            SqlCommand cmd = new SqlCommand(query, conn);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }


        public void fetchAdmin()
        {
            string q = "sp_fetchADmin";
            SqlConnection conn = new SqlConnection(connString); 

            SqlCommand cmd = new SqlCommand(q, conn); 
            conn.Open(); 
            SqlDataReader rdr = cmd.ExecuteReader();
            GridView1.DataSource = rdr;
            GridView1.DataBind();
            conn.Close(); 
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            string q = $"sp_fetchAdminGrid '{searchValue.Text}'";
            SqlConnection conn = new SqlConnection(connString);

            SqlCommand cmd = new SqlCommand(q, conn);
            conn.Open();
            SqlDataReader rdr = cmd.ExecuteReader();
            GridView1.DataSource = rdr;
            GridView1.DataBind();
            conn.Close();
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            fetchAdmin();
        }
    }
}