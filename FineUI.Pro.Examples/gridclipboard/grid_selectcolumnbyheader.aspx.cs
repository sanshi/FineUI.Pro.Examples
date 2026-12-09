using System;

namespace FineUI.Pro.Examples.gridclipboard
{
    public partial class grid_selectcolumnbyheader : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = CellRangeOrders.GetHeaderRows();
                Grid1.DataBind();
            }
        }

        protected void Grid1_Sort(object sender, GridSortEventArgs e)
        {
            // 两列都按数值排序，列名或图标发起的回发使用相同的排序规则。
            string sortField = e.SortField == "Quantity" ? "Quantity" : "Amount";
            string sortDirection = e.SortDirection == "DESC" ? "DESC" : "ASC";
            var orders = CellRangeOrders.GetHeaderRows().DefaultView;
            orders.Sort = sortField + " " + sortDirection;
            Grid1.DataSource = orders;
            Grid1.DataBind();
        }
    }
}
