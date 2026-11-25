using System;
using System.Data;

namespace FineUI.Pro.Examples.datalist
{
    public partial class datalist_details : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                return;
            }

            foreach (DataRow row in DataSourceUtil.GetCountryTable().Rows)
            {
                var item = new DataListItem(row["Name"].ToString(), row["Id"].ToString());
                string imageUrl = PageContext.ResolveUrl("~/res/icon/flag_" + row["Image"] + ".png");
                item.NavigateUrl = "#";
                item.ShowArrow = true;
                item.Attributes["imageUrl"] = imageUrl;
                item.Attributes["description"] = row["Desc"].ToString();
                DataListCountries.Items.Add(item);
            }
        }
    }
}
