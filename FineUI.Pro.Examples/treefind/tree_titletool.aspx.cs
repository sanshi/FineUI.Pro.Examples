using System;

namespace FineUI.Pro.Examples.treefind
{
    public partial class tree_titletool : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PageManager1.RequireModules(ClientModule.TreeFind);
                Tree1.SelectedNodeID = "zhumadian";
            }
        }
    }
}
