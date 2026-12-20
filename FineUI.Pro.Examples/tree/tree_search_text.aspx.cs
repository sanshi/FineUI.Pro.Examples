using System;

namespace FineUI.Pro.Examples.tree
{
    public partial class tree_search_text : PageBase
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
            string keyword = Tree1.SearchText;
            labResult.Text = "当前关键词：" + (string.IsNullOrEmpty(keyword) ? "（空）" : keyword);
        }

        protected void btnSet_Click(object sender, EventArgs e)
        {
            Tree1.SearchText = "陈庄";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Tree1.SearchText = string.Empty;
        }
    }
}
