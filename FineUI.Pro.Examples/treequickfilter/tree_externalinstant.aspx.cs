using System;

namespace FineUI.Pro.Examples.treequickfilter
{
    public partial class tree_externalinstant : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // 树内没有过滤框，先为外部输入框调用 setQuickFilterText() 准备过滤脚本。
                PageManager1.RequireModules(ClientModule.TreeQuickFilter);
                Tree1.SelectedNodeID = "zhumadian";
            }
        }
    }
}
