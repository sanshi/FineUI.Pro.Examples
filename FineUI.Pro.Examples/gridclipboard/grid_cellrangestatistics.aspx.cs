using System;

namespace FineUI.Pro.Examples.gridclipboard
{
    public partial class grid_cellrangestatistics : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = CellRangeOrders.GetStatisticsRows();
                Grid1.DataBind();
            }
        }
    }
}
