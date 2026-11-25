using System;

namespace FineUI.Pro.Examples.form
{
    public partial class checkboxlist_item_renderer : PageBase
    {
        protected void btnReadSelection_Click(object sender, EventArgs e)
        {
            string value = string.Join(", ", cblPackages.SelectedValueArray);
            labResult.Text = "选中值：" + (string.IsNullOrEmpty(value) ? "无" : value);
        }
    }
}
