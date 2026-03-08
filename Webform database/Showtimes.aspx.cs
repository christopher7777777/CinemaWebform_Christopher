using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication
{
    public partial class showtimes : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            lblError.Text = "";
            SqlDataSource1.Insert();
        }

        protected void SqlDataSource1_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                lblError.Text = "This ID already exists.";
            }
            else
            {
                txtId.Text = "";
                txtDate.Text = "";
                txtTime.Text = "";
                txtPrice.Text = "";
                txtRef.Text = "";
            }
        }

        protected void SqlDataSource1_Updated(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                lblError.Text = "Update Error: " + e.Exception.Message;
            }
        }
    }
}