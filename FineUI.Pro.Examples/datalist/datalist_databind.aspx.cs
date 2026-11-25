using System;
using System.Linq;
using System.Data;

namespace FineUI.Pro.Examples.datalist
{
    public partial class datalist_databind : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCities(false);
            }
        }

        private void LoadCities(bool reverse)
        {
            DataTable table = CreateCityTable();
            if (reverse)
            {
                table.Rows.Add("guangzhou", "广州");
                table.Rows.Add("shanghai", "上海");
                table.Rows.Add("beijing", "北京");
            }
            else
            {
                table.Rows.Add("beijing", "北京");
                table.Rows.Add("shanghai", "上海");
                table.Rows.Add("guangzhou", "广州");
            }

            DataList1.DataSource = table;
            DataList1.DataBind();
            ViewState["LoadedCount"] = 0;
            labResult.Text = "数据数量：" + DataList1.Items.Count;
        }

        private static DataTable CreateCityTable()
        {
            DataTable table = new DataTable();
            table.Columns.Add("Id", typeof(string));
            table.Columns.Add("Name", typeof(string));
            return table;
        }

        protected void btnReload_Click(object sender, EventArgs e)
        {
            LoadCities(true);
            btnAppend.Enabled = true;
            btnAppend.Text = "加载更多";
        }

        protected void btnAppend_Click(object sender, EventArgs e)
        {
            int loadedCount = Convert.ToInt32(ViewState["LoadedCount"]);
            var remainingCities = new[]
            {
                new { Id = "shenzhen", Name = "深圳" },
                new { Id = "hangzhou", Name = "杭州" },
                new { Id = "nanjing", Name = "南京" }
            };
            if (loadedCount < 0 || loadedCount >= remainingCities.Length)
            {
                return;
            }

            // 每次最多取两个城市，最后一批只剩南京，按实际追加的数量推进。
            var nextCities = remainingCities.Skip(loadedCount).Take(2).ToArray();
            loadedCount += nextCities.Length;
            DataList1.AppendData(nextCities);
            ViewState["LoadedCount"] = loadedCount;
            labResult.Text = "数据数量：" + (3 + loadedCount);
            if (loadedCount == remainingCities.Length)
            {
                btnAppend.Text = "全部加载完毕";
                btnAppend.Enabled = false;
            }
        }
    }
}
