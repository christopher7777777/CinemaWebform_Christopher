using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
            }
        }

        private void LoadStats()
        {
            try
            {
                DataView dv = (DataView)dsStats.Select(DataSourceSelectArguments.Empty);
                if (dv != null && dv.Count > 0)
                {
                    lblUsers.Text = dv[0]["UserCount"].ToString();
                    lblMovies.Text = dv[0]["MovieCount"].ToString();
                    lblTickets.Text = dv[0]["TicketCount"].ToString();
                }
            }
            catch
            {
                lblUsers.Text = "!";
                lblMovies.Text = "!";
                lblTickets.Text = "!";
            }
        }
    }
}
