using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.IO;

namespace FineUI.Pro.Examples.grid
{
    public partial class grid_groupfield_manycolumns : PageBase
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            foreach (var column in MonthlyReport.CreateColumns())
            {
                Grid1.Columns.Add(column);
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = MonthlyReport.CreateRows();
                Grid1.DataBind();
            }
        }
    }
}
