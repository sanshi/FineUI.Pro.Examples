using System;

namespace FineUI.Pro.Examples.treefind
{
    public partial class tree_toolbar : PageBase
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
