using System;
using FineUI.Pro.Examples.Code;

namespace FineUI.Pro.Examples.dropdownlist
{
    public partial class dataurlswitchsource : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlCustomer.SelectedValue = "C00308";
                ddlRegionCustomer.SelectedValue = "C00105";
            }
        }

        protected void btnChangeSource_Click(object sender, EventArgs e)
        {
            ddlCustomer.ForceSelection = true;
            ddlCustomer.DataUrl = "~/DropDownList/DataUrlData.ashx?source=second";
        }

        protected void btnRestoreSource_Click(object sender, EventArgs e)
        {
            ddlCustomer.ForceSelection = true;
            ddlCustomer.DataUrl = "~/DropDownList/DataUrlData.ashx?source=first";
        }

        protected void btnReadRegion_Click(object sender, EventArgs e)
        {
            string region = ddlRegion.SelectedValue == "shenzhen" ? "shenzhen" : "shanghai";
            labRegionResult.Text = DataUrlCustomers.ReadSelection(ddlRegionCustomer.SelectedValueArray, null, region);
        }

        protected void ddlRegion_SelectedIndexChanged(object sender, EventArgs e)
        {
            string region = ddlRegion.SelectedValue == "shenzhen" ? "shenzhen" : "shanghai";
            // 上级地区改变后先清空下级选择，不能继续带着上一地区的客户编号。
            ddlRegionCustomer.ClearSelection();
            ddlRegionCustomer.DataUrl = "~/DropDownList/DataUrlData.ashx?region=" + region;
        }
    }
}
