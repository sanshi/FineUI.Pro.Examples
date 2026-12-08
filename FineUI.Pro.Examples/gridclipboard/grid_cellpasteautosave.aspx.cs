using System;
using System.Data;
using Newtonsoft.Json.Linq;

namespace FineUI.Pro.Examples.gridclipboard
{
    public partial class grid_cellpasteautosave : PageBase
    {
        private const string SessionKey = "GridClipboard.CellPaste.Orders";
        private static readonly string[] EditableFields = { "Code", "Quantity", "Amount", "Remark" };

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = GetOrders();
                Grid1.DataBind();

                // 样本文本保留编号 00011 的前导零，粘贴时按制表符分列、换行符分行。
                txaPasteSource.Text = "00011\t11\t110.25\t上海仓\n"
                    + "00012\t12\t120.25\t南京仓\n"
                    + "00013\t13\t130.25\t杭州仓\n"
                    + "00014\t14\t140.25\t苏州仓\n"
                    + "00015\t15\t150.25\t合肥仓";
            }
        }

        private DataTable GetOrders()
        {
            var saved = Session[SessionKey] as DataTable;
            if (saved != null)
            {
                return saved;
            }

            return CellPasteOrders.GetRows();
        }

        protected void Grid1_AfterEdit(object sender, GridAfterEditEventArgs e)
        {
            var changes = Grid1.GetModifiedData();
            var orders = GetOrders().Copy();
            orders.PrimaryKey = new[] { orders.Columns["Id"] };
            int orderCount = 0;
            int cellCount = 0;

            // 按稳定的订单 ID 保存本次带回的字段，未修改的列继续使用原值。
            foreach (JObject change in changes)
            {
                var order = orders.Rows.Find(change.Value<string>("id"));
                var values = change["values"] as JObject;
                if (order == null || values == null || change.Value<string>("status") != "modified")
                {
                    continue;
                }

                foreach (string field in EditableFields)
                {
                    JToken value;
                    if (values.TryGetValue(field, out value))
                    {
                        order[field] = value.ToObject(orders.Columns[field].DataType);
                        cellCount++;
                    }
                }
                orderCount++;
            }

            Session[SessionKey] = orders;
            Grid1.DataSource = orders;
            Grid1.DataBind();
            labResult.Text = string.Format("保存结果：已保存 {0} 笔订单、{1} 个单元格。", orderCount, cellCount);
        }
    }
}
