using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace emp
{
    public partial class addEmpList : System.Web.UI.Page
    {
        string connString = "Data Source=.;Initial Catalog=SANTOHS_IT;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Database_Role();
                Database_status(); // Load statuses on initial page load
            }
        }

        protected void rolDrop_SelectedIndexChanged(object sender, EventArgs e)
        {
            deptDrop.Visible = true;
            managerDrop.Visible = true;
            DesinationDrop.Visible = true;

            string selectedRole = rolDrop.SelectedItem.Text.Trim();

            if (selectedRole == "Admin")
            {
                deptDrop.Visible = false;
                managerDrop.Visible = false;
                DesinationDrop.Visible = false;
            }
            else if (selectedRole == "Manager") // Fixed string layout issue
            {
                Database_Dept();
                managerDrop.Visible = false;
                DesinationDrop.Visible = false;
            }
            else
            {
                Database_Dept();
            }
        }

        protected void deptDrop_SelectedIndexChanged(object sender, EventArgs e)
        {
            deptDrop.Visible = true;
            managerDrop.Visible = true;
            DesinationDrop.Visible = true;

            string dept_name = deptDrop.SelectedItem.Text;
            string selectedRole = rolDrop.SelectedItem.Text.Trim();

            // Populate relevant dependent dropdowns
            Database_manager(dept_name);
            Database_desgination(dept_name);

            // Hide controls based on role constraints
            if (selectedRole == "Manager")
            {
                deptDrop.Visible = true;
                managerDrop.Visible = false;
                DesinationDrop.Visible = false;
            }
        }

        protected void managerDrop_SelectedIndexChanged(object sender, EventArgs e)
        {
        }

        protected void DesinationDrop_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Keeps controls visible if role is Employee during interaction
            if (rolDrop.SelectedItem.Text.Trim() == "Employee")
            {
                deptDrop.Visible = true;
                DesinationDrop.Visible = true;
                managerDrop.Visible = true;
            }
        }

        protected void statusDrop_SelectedIndexChanged(object sender, EventArgs e)
        {
        }



        protected void Button1_Click(object sender, EventArgs e)
        {
            string selectedRole = rolDrop.SelectedItem.Text.Trim();
            string query = "";

            if (selectedRole == "Admin")
            {
                query = $@"EXEC sp_insertAdmin 
            '{nameIn.Text}', 
            '{statusDrop.SelectedItem.Text}'";
            }
            else if (selectedRole == "Manager")
            {
                query = $@"EXEC sp_insertManager 
            '{nameIn.Text}', 
            '{statusDrop.SelectedItem.Text}', 
            '{deptDrop.SelectedValue}'";
            }
            else 
            {
                query = $@"EXEC sp_insertEmployee 
            '{nameIn.Text}', 
            '{photoIn.Text}', 
            '{emailIn.Text}', 
            '{contactIn.Text}', 
            '{dobIn.Text}', 
            '{rolDrop.SelectedItem.Text}', 
            '{(deptDrop.SelectedIndex >= 0 ? deptDrop.SelectedItem.Text : "")}', 
            '{(managerDrop.SelectedIndex >= 0 ? managerDrop.SelectedItem.Text : "")}', 
            '{(DesinationDrop.SelectedIndex >= 0 ? DesinationDrop.SelectedItem.Text : "")}', 
            '{statusDrop.SelectedItem.Text}', 
            '{(DesinationDrop.SelectedValue == "" ? "0" : DesinationDrop.SelectedValue)}', 
            '{(managerDrop.SelectedValue == "" ? "0" : managerDrop.SelectedValue)}'";
            }

            
            SqlConnection conn = new SqlConnection(connString);
            SqlCommand cmd = new SqlCommand(query, conn);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();

            Response.Write($"<script>alert('{selectedRole} Inserted Successfully!');</script>");
        }

        public void Database_Role()
        {
            string q = "sp_fetchRole";
            SqlConnection conn = new SqlConnection(connString);
            conn.Open();

            SqlCommand cmd = new SqlCommand(q, conn);
            SqlDataReader rdr = cmd.ExecuteReader();
            rolDrop.DataSource = rdr;
            rolDrop.DataTextField = "role_name";
            rolDrop.DataValueField = "role_id";
            rolDrop.DataBind();

            conn.Close();
        }

        public void Database_Dept()
        {
            string q = "sp_fetcDept";
            SqlConnection conn = new SqlConnection(connString);
            conn.Open();

            SqlCommand cmd = new SqlCommand(q, conn);
            SqlDataReader rdr = cmd.ExecuteReader();
            deptDrop.DataSource = rdr;
            deptDrop.DataTextField = "dept_name";
            deptDrop.DataValueField = "dept_id";
            deptDrop.DataBind();

            conn.Close();
        }

        public void Database_manager(string dept_name)
        {
            string q = $"sp_fetchManager '{dept_name}'";
            SqlConnection conn = new SqlConnection(connString);
            conn.Open();

            SqlCommand cmd = new SqlCommand(q, conn);
            SqlDataReader rdr = cmd.ExecuteReader();
            managerDrop.DataSource = rdr;
            managerDrop.DataTextField = "manager_name";
            managerDrop.DataValueField = "manager_id";
            managerDrop.DataBind();

            conn.Close();
        }

        public void Database_desgination(string dept_name)
        {
            // FIXED: Pointed query to your designation collection procedure 
            string q = $"sp_fetchDesignation '{dept_name}'";

            SqlConnection conn = new SqlConnection(connString);
            conn.Open();

            SqlCommand cmd = new SqlCommand(q, conn);
            SqlDataReader rdr = cmd.ExecuteReader();

            // FIXED: Target changed from managerDrop to DesinationDrop
            DesinationDrop.DataSource = rdr;
            DesinationDrop.DataTextField = "designation_name";
            DesinationDrop.DataValueField = "designation_id";
            DesinationDrop.DataBind();

            conn.Close();
        }

        public void Database_status()
        {
           
        }
    }
}