using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;

namespace FineUI.Pro.Examples.mobile.datalist
{
    public partial class datalist_linktopanel_group : MobilePageBase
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
            DataList1.DataGroupField = "Group";
            DataList1.DataSource = DataSourceUtil.GetCountryTable();
            DataList1.DataBind();
        }


        

        protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
        {
            DataRowView row = e.DataItem as DataRowView;
            e.Item.Value = row["Id"].ToString();


            e.Item.Text = row["Name"].ToString();
            string imageUrl = PageContext.ResolveUrl("~/res/icon/flag_" + row["Image"] + ".png");
            string description = row["Desc"].ToString();
            e.Item.Display = String.Format(DATALIST_ITEM_TEMPLATE,
                HttpUtility.HtmlEncode(imageUrl),
                HttpUtility.HtmlEncode(e.Item.Text),
                HttpUtility.HtmlEncode(description));

            e.Item.Attributes["imageUrl"] = imageUrl;
            e.Item.Attributes["description"] = description;

            e.Item.NavigateUrl = "#";
            e.Item.ShowArrow = true;

        }
 
    }
}
