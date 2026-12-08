using System;
using FineUI.Pro.Examples.Code;

namespace FineUI.Pro.Examples.dropdownlist
{
    public partial class dataurlselectedvaluelookup : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlCustomer.SelectedValue = "C00105";
            }
        }

        protected void btnSelectPreset_Click(object sender, EventArgs e)
        {
            ddlCustomer.SelectedValue = "C00308";
        }
    }
}
