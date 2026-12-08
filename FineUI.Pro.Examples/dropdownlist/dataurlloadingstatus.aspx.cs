using System;
using FineUI.Pro.Examples.Code;

namespace FineUI.Pro.Examples.dropdownlist
{
    public partial class dataurlloadingstatus : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSlow_Click(object sender, EventArgs e)
        {
            ddlCustomer.ClearSelection();
            ddlCustomer.DataUrl = "~/DropDownList/DataUrlData.ashx?scenario=slow";
        }

        protected void btnEmpty_Click(object sender, EventArgs e)
        {
            ddlCustomer.ClearSelection();
            ddlCustomer.DataUrl = "~/DropDownList/DataUrlData.ashx?scenario=empty";
        }

        protected void btnFailure_Click(object sender, EventArgs e)
        {
            ddlCustomer.ClearSelection();
            ddlCustomer.DataUrl = "~/DropDownList/DataUrlData.ashx?scenario=retry&caseId=" + Guid.NewGuid().ToString("N");
        }

        protected void btnInvalidSelection_Click(object sender, EventArgs e)
        {
            ddlCustomer.ClearSelection();
            ddlCustomer.DataUrl = "~/DropDownList/DataUrlData.ashx";
            ddlCustomer.SelectedValue = "C99999";
        }
    }
}
