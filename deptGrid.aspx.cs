using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace emp
{
    public partial class deptGrid : System.Web.UI.Page
    {
        String connString = "Data Source=.;Initial Catalog=SANTOHS_IT;Integrated Security=True;";
        protected void Page_Load(object sender, EventArgs e)
        {
                if (!IsPostBack)
                fetchDept();
        
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string query = $@"sp_insertDept '{TextBox1.Text}','{DropDownList1.SelectedItem.Text}'";
            SqlConnection conn = new SqlConnection(connString);
            SqlCommand cmd = new SqlCommand(query, conn);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }
        protected void Button4_Click(object sender, EventArgs e)
        {
            string q = $"sp_searchDeptGrid '{searchValue.Text}'";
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
            fetchDept();
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        public void fetchDept()
        {
            string q = "sp_fetcDept";
            SqlConnection conn = new SqlConnection(connString);

            SqlCommand cmd = new SqlCommand(q, conn);
            conn.Open();
            SqlDataReader rdr = cmd.ExecuteReader();
            GridView1.DataSource = rdr;
            GridView1.DataBind();
            conn.Close();
        }
    }
}