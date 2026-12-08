using System;

namespace FineUI.Pro.Examples.grid
{
    public partial class grid_rowsort_tree_rules : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = DirectorySortState.Load(Session, DirectorySortMode.ProtectCommon);
                Grid1.DataBind();
            }
        }

        protected void Grid1_RowDataBound(object sender, GridRowEventArgs e)
        {
            // 初始展开 basic 和 common，让拖动来源、受保护目录及其子项同时可见。
            if (e.RowID == "50" || e.RowID == "200")
            {
                e.TreeNodeExpanded = true;
            }
        }

        protected void Page_CustomEvent(object sender, CustomEventArgs e)
        {
            if (e.EventName == "SaveDirectory")
            {
                var rows = e.EventArgumentsAsJObject?["rows"] as Newtonsoft.Json.Linq.JArray;
                bool saved = DirectorySortState.TrySave(Session, DirectorySortMode.ProtectCommon, rows);
                PageContext.RegisterStartupScript(saved ? "completeDirectorySave(true);" : "completeDirectorySave(false);");
            }
        }
    }
}
