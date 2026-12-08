using System;

namespace FineUI.Pro.Examples.tree
{
    public partial class tree_auto_hide_expanders : PageBase
    {
        protected void cbxAutoHide_CheckedChanged(object sender, EventArgs e)
        {
            Tree1.AutoHideExpanders = cbxAutoHide.Checked;
        }
    }
}
