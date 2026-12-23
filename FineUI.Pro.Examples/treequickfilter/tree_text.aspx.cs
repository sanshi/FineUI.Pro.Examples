using System;

namespace FineUI.Pro.Examples.treequickfilter
{
    public partial class tree_text : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Tree1.SelectedNodeID = "zhumadian";
            }
        }

        protected void btnRead_Click(object sender, EventArgs e)
        {
            string keyword = Tree1.QuickFilterText;
            labResult.Text = "当前关键词：" + (string.IsNullOrEmpty(keyword) ? "（空）" : keyword);
        }

        protected void btnSet_Click(object sender, EventArgs e)
        {
            Tree1.QuickFilterText = "陈庄";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Tree1.QuickFilterText = string.Empty;
        }
    }
}
