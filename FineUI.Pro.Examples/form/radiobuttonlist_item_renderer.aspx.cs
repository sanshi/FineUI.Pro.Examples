using System;

namespace FineUI.Pro.Examples.form
{
    public partial class radiobuttonlist_item_renderer : PageBase
    {
        protected void btnReadSelection_Click(object sender, EventArgs e)
        {
            string value = rblDelivery.SelectedValue;
            labResult.Text = "选中值：" + (string.IsNullOrEmpty(value) ? "无" : value);
        }
    }
}
