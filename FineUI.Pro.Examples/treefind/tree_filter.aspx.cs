using System;

namespace FineUI.Pro.Examples.treefind
{
    public partial class tree_filter : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PageManager1.RequireModules(ClientModule.TreeFind);
                btnFind.Attributes["aria-label"] = btnFind.ToolTip;
                Tree1.SelectedNodeID = "zhumadian";
            }
        }
    }
}
