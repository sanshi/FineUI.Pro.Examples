using System;
using System.Data;

namespace FineUI.Pro.Examples.gridclipboard
{
    public partial class grid_cellpasterepeat : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = GetRows();
                Grid1.DataBind();

                txaWarehouseSource.Text = "上海仓";
                txaShiftSource.Text = "早班\n"
                    + "晚班";
            }
        }

        private static DataTable GetRows()
        {
            var table = new DataTable();
            table.Columns.Add("Id", typeof(string));
            table.Columns.Add("OrderNo", typeof(string));
            table.Columns.Add("Warehouse", typeof(string));
            table.Columns.Add("Shift", typeof(string));
            table.Columns.Add("Channel", typeof(string));
            table.Columns.Add("Status", typeof(string));

            for (int id = 101; id <= 108; id++)
            {
                table.Rows.Add(id.ToString(), "DD-" + id, "待分配", "待分配", id <= 104 ? "直营网店" : "企业直采", "待排班");
            }
            return table;
        }
    }
}
