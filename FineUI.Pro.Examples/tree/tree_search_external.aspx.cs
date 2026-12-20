using System;

namespace FineUI.Pro.Examples.tree
{
    public partial class tree_search_external : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Tree1.SelectedNodeID = "zhumadian";
            }
        }
    }
}
