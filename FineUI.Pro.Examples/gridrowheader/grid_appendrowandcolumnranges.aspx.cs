using FineUI.Pro.Examples.gridclipboard;
using System;

namespace FineUI.Pro.Examples.gridrowheader
{
    public partial class grid_appendrowandcolumnranges : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = CellRangeOrders.GetHeaderRows();
                Grid1.DataBind();
            }
        }
    }
}
