using FineUI.Pro.Examples.gridcellmenu;
using System;

namespace FineUI.Pro.Examples.gridrowpinning
{
    public partial class grid_pinsinglerow : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = CellMenuOrders.GetDispatchRows();
                Grid1.DataBind();
            }
        }
    }
}
