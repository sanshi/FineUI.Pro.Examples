using System;

namespace FineUI.Pro.Examples.treequickfilter
{
    public partial class tree_basic : PageBase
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
