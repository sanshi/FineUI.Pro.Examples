using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;

namespace FineUI.Pro.Examples.mobile.datalist
{
    public partial class datalist_more : MobilePageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }


        private void LoadData()
        {
            DataList1.DataSource = GetDataByIndex(0);
            DataList1.DataBind();
        }

        private void LoadNextData()
        {
            int nextBatch = Convert.ToInt32(DataList1.AttributeDataTag) + 1;
            if (nextBatch < 1 || nextBatch > 4)
            {
                return;
            }

            // Pro 追加时会重新显示整张列表。用原始数据恢复旧批次的图文，再追加本次加载的国家。
            DataTable previousRows = GetDataByIndex(0);
            for (int batch = 1; batch < nextBatch; batch++)
            {
                previousRows.Merge(GetDataByIndex(batch));
            }
            DataList1.DataSource = previousRows;
            DataList1.DataBind();

            DataList1.AppendData(GetDataByIndex(nextBatch));
            DataList1.AttributeDataTag = nextBatch.ToString();
            if (nextBatch == 4)
            {
                btnMore.Enabled = false;
                btnMore.Text = "全部加载完毕";
            }
        }

        private DataTable GetDataByIndex(int dataIndex)
        {
            DataTable table = DataSourceUtil.GetCountryTable();
            if (dataIndex > 0)
            {
                foreach (DataRow row in table.Rows)
                {
                    var rowId = row["Id"].ToString();
                    var rowName = row["Name"].ToString();

                    row["Id"] = rowId + '_' + (dataIndex + 1).ToString();
                    row["Name"] = rowName + ' ' + (dataIndex + 1).ToString();
                }
            }
            return table;
        }


        protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
        {
            DataRowView row = e.DataItem as DataRowView;
            e.Item.Value = row["Id"].ToString();

            e.Item.Text = row["Name"].ToString();
            string imageUrl = PageContext.ResolveUrl("~/res/icon/flag_" + row["Image"] + ".png");
            e.Item.Display = String.Format(DATALIST_ITEM_TEMPLATE,
                HttpUtility.HtmlEncode(imageUrl),
                HttpUtility.HtmlEncode(e.Item.Text),
                HttpUtility.HtmlEncode(row["Desc"].ToString()));
        }


        protected void btnMore_Click(object sender, EventArgs e)
        {
            LoadNextData();
        }

    }
}
