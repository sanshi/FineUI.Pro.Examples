using System;

namespace FineUI.Pro.Examples.gridcellmenu
{
    public partial class grid_builtincellmenu : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = CellMenuOrders.GetRows();
                Grid1.DataBind();
                Grid2.DataSource = CellMenuOrders.GetRows();
                Grid2.DataBind();
            }
        }
    }
}
