using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;

namespace FineUI.Pro.Examples.mobile.datalist
{
    public partial class datalist_linktopanel_group_arrow : MobilePageBase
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

        protected static readonly string DATALIST_ITEM_TEMPLATE_CHINA = "<table class=\"item-table\"><tr><td><img class=\"item-img\" src=\"{0}\"><div class=\"item-text\">{1}</div><div class=\"item-desc china\">{2}</div></td></tr></table>";


        protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
        {
            DataRowView row = e.DataItem as DataRowView;
            e.Item.Value = row["Id"].ToString();

            e.Item.Text = row["Name"].ToString();
            string imageUrl = PageContext.ResolveUrl("~/res/icon/flag_" + row["Image"] + ".png");
            string description = row["Desc"].ToString();
            string groupName = row["Group"].ToString();

            bool opensDetails = e.Item.Text != "中国";
            string template = opensDetails ? DATALIST_ITEM_TEMPLATE : DATALIST_ITEM_TEMPLATE_CHINA;
            e.Item.Display = String.Format(template,
                HttpUtility.HtmlEncode(imageUrl),
                HttpUtility.HtmlEncode(e.Item.Text),
                HttpUtility.HtmlEncode(description));

            if (opensDetails)
            {
                e.Item.NavigateUrl = "#";
                e.Item.ShowArrow = groupName == "欧洲";
                e.Item.Attributes["imageUrl"] = imageUrl;
                e.Item.Attributes["description"] = description;
            }

        }

    }
}
