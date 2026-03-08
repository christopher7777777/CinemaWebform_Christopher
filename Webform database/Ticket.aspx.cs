using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication
{
    public partial class ticket : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            lblError.Text = "";
            SqlDataSource2.Insert();
        }

        protected void SqlDataSource2_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                lblError.Text = "This ID already exists.";
            }
            else
            {
                txtId.Text = "";
                txtPrice.Text = "";
                txtStatus.Text = "";
                txtDiscount.Text = "";
                txtUser.Text = "";
                txtBookingId.Text = "";
                txtCancelTime.Text = "";
            }
        }
    }
}