using System;
using FineUI.Pro.Examples.Code;

namespace FineUI.Pro.Examples.dropdownlist
{
    public partial class dataurlsearch : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRead_Click(object sender, EventArgs e)
        {
            labResult.Text = DataUrlCustomers.ReadSelection(ddlCustomer.SelectedValueArray);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlCustomer.ClearSelection();
        }
    }
}
