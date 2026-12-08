using FineUI.Pro.Examples.gridcellmenu;
using System;

namespace FineUI.Pro.Examples.gridrowheader
{
    public partial class grid_copyrowpreservingselection : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = CellMenuOrders.GetRows();
                Grid1.DataBind();
            }
        }
    }
}
