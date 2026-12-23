using System;

namespace FineUI.Pro.Examples.tree
{
    public partial class tree_filter_external_instant : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // 树内没有过滤框，先为外部输入框调用 filterNodes() 准备过滤脚本。
                PageManager1.RequireModules(ClientModule.TreeFilter);
                Tree1.SelectedNodeID = "zhumadian";
            }
        }
    }
}
