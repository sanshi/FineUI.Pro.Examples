using System;

namespace FineUI.Pro.Examples.gridclipboard
{
    public partial class grid_cellpastefromexcel : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = CellPasteOrders.GetRows();
                Grid1.DataBind();

                // 样本文本保留编号 00123 的前导零，粘贴时按制表符分列、换行符分行。
                txaPasteSource.Text = "00123\t12\t1234.50\t上海仓\n"
                    + "00124\t8\t260.00\t杭州仓\n"
                    + "00125\t5\t99.50\t苏州仓";
            }
        }
    }
}
