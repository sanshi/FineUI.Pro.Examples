using System;
using System.Data;

namespace FineUI.Pro.Examples.gridclipboard
{
    public partial class grid_cellpastevalidation : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = GetRows();
                Grid1.DataBind();

                txaInvalidSource.Text = "11\t999\t一号货架\n"
                    + "19\t999\t二号货架\n"
                    + "三件\t999\t三号货架";
                txaValidSource.Text = "11\t999\t一号货架\n"
                    + "19\t999\t二号货架\n"
                    + "28\t999\t三号货架";
            }
        }

        private static DataTable GetRows()
        {
            var table = new DataTable();
            table.Columns.Add("Id", typeof(string));
            table.Columns.Add("Product", typeof(string));
            table.Columns.Add("Counted", typeof(int));
            table.Columns.Add("Book", typeof(int));
            table.Columns.Add("Remark", typeof(string));
            table.Columns.Add("Location", typeof(string));

            table.Rows.Add("101", "标签纸", 10, 12, "待复核", "A 区");
            table.Rows.Add("102", "文件夹", 20, 21, "待复核", "A 区");
            table.Rows.Add("103", "记号笔", 30, 31, "待复核", "A 区");
            table.Rows.Add("104", "装订夹", 35, 35, "已核对", "B 区");
            table.Rows.Add("105", "快递袋", 48, 50, "待复核", "B 区");
            table.Rows.Add("106", "封箱胶带", 24, 24, "已核对", "B 区");
            table.Rows.Add("107", "凭证盒", 13, 15, "待复核", "C 区");
            table.Rows.Add("108", "热敏纸", 21, 21, "已核对", "C 区");
            return table;
        }
    }
}
