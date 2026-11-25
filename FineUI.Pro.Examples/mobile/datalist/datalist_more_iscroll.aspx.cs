using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;

namespace FineUI.Pro.Examples.mobile.datalist
{
    public partial class datalist_more_iscroll : MobilePageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        protected void Page_CustomEvent(object sender, CustomEventArgs e)
        {
            if (e.EventName == "PullUpAction")
            {
                LoadNextData();
            }
        }


        private void LoadData()
        {
            DataList1.DataSource = GetDataByIndex(1);
            DataList1.DataBind();
        }

        private void LoadNextData()
        {
            int nextBatch = Convert.ToInt32(DataList1.AttributeDataTag) + 1;
            if (nextBatch < 2 || nextBatch > 3)
            {
                return;
            }

            // Pro 追加时会重新显示整张列表。用原始数据恢复旧批次的图文，再追加本次加载的国家。
            DataTable previousRows = GetDataByIndex(1);
            for (int batch = 2; batch < nextBatch; batch++)
            {
                previousRows.Merge(GetDataByIndex(batch));
            }
            DataList1.DataSource = previousRows;
            DataList1.DataBind();

            DataList1.DataSource = GetDataByIndex(nextBatch);
            DataList1.DataBind(true);
            DataList1.AttributeDataTag = nextBatch.ToString();
        }

        private DataTable GetDataByIndex(int dataIndex)
        {
            DataTable table = DataSourceUtil.GetCountryTable();
            if (dataIndex >= 2)
            {
                foreach (DataRow row in table.Rows)
                {
                    var rowId = row["Id"].ToString();
                    var rowName = row["Name"].ToString();

                    row["Id"] = rowId + '_' + dataIndex.ToString();
                    row["Name"] = rowName + ' ' + dataIndex.ToString();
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
