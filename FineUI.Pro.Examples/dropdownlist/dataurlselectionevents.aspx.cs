using System;
using FineUI.Pro.Examples.Code;

namespace FineUI.Pro.Examples.dropdownlist
{
    public partial class dataurlselectionevents : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlCustomer.SelectedValue = "C00105";
            }
        }

        protected void btnRead_Click(object sender, EventArgs e)
        {
            labResult.Text = DataUrlCustomers.ReadSelection(ddlCustomer.SelectedValueArray);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlCustomer.ClearSelection();
        }

        protected void ddlCustomer_SelectedIndexChanged(object sender, EventArgs e)
        {
            labEventResult.Text = "用户选择变化：" + DataUrlCustomers.ReadSelection(ddlCustomer.SelectedValueArray);
        }
    }
}
