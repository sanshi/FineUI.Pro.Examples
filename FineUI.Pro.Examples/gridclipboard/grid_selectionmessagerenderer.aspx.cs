using System;

namespace FineUI.Pro.Examples.gridclipboard
{
    public partial class grid_selectionmessagerenderer : PageBase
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
