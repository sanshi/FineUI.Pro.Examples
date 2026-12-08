using System;
using FineUI.Pro.Examples.Code;

namespace FineUI.Pro.Examples.dropdownlist
{
    public partial class dataurlcrosspageselection : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlInitialCustomers.SelectedValueArray = new string[] { "C00105", "C00308" };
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

        protected void btnReadInitial_Click(object sender, EventArgs e)
        {
            labInitialResult.Text = DataUrlCustomers.ReadSelection(ddlInitialCustomers.SelectedValueArray);
        }
    }
}
