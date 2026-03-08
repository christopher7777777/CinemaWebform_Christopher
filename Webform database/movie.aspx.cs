using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication
{
    public partial class movie : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                lblError.Text = "";
                SqlDataSource1.Insert();
            }
            catch (Exception ex)
            {
                lblError.Text = "Input Error: Check date or numeric formats.";
            }
        }

        protected void SqlDataSource1_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                string msg = e.Exception.Message.ToLower();

                // ORA-00001: unique constraint violated
                if (msg.Contains("unique") || msg.Contains("primary"))
                    lblError.Text = "Conflict: This ID already exists.";
                // ORA-02291: integrity constraint violated - parent key not found
                else if (msg.Contains("integrity") || msg.Contains("parent") || msg.Contains("reference"))
                    lblError.Text = "Reference Error: The Ticket ID does not exist.";
                else
                    lblError.Text = "System Error: " + e.Exception.Message;
            }
            else
            {
                txtId.Text = "";
                txtTitle.Text = "";
                txtDuration.Text = "";
                txtGenre.Text = "";
                txtLang.Text = "";
                txtRelease.Text = "";
                txtTicketRef.Text = "";
            }
        }
    }
}