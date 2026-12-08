using System;

namespace FineUI.Pro.Examples.grid
{
    public partial class grid_rowsort_tree : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = DirectorySortState.Load(Session, DirectorySortMode.SameParent);
                Grid1.DataBind();
            }
        }

        protected void Grid1_RowDataBound(object sender, GridRowEventArgs e)
        {
            if (e.RowID == "50")
            {
                e.TreeNodeExpanded = true;
            }
        }

        protected void Page_CustomEvent(object sender, CustomEventArgs e)
        {
            if (e.EventName == "SaveDirectory")
            {
                var rows = e.EventArgumentsAsJObject?["rows"] as Newtonsoft.Json.Linq.JArray;
                bool saved = DirectorySortState.TrySave(Session, DirectorySortMode.SameParent, rows);
                PageContext.RegisterStartupScript(saved ? "completeDirectorySave(true);" : "completeDirectorySave(false);");
            }
        }
    }
}
