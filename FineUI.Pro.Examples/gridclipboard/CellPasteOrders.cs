using System.Data;

namespace FineUI.Pro.Examples.gridclipboard
{
    public static class CellPasteOrders
    {
        // 每次新建八笔待分配订单，让首次粘贴和刷新未保存修改时都有相同的起始数据。
        public static DataTable GetRows()
        {
            var orders = new DataTable();
            orders.Columns.Add("Id", typeof(string));
            orders.Columns.Add("Code", typeof(string));
            orders.Columns.Add("Quantity", typeof(int));
            orders.Columns.Add("Amount", typeof(decimal));
            orders.Columns.Add("Remark", typeof(string));
            orders.Columns.Add("Channel", typeof(string));
            for (int index = 1; index <= 8; index++)
            {
                orders.Rows.Add((100 + index).ToString(), "待分配-" + index, 1, 0m, "待确认", index <= 4 ? "直营网店" : "企业直采");
            }
            return orders;
        }
    }
}
