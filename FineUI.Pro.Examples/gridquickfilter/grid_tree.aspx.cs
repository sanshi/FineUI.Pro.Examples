using System;

namespace FineUI.Pro.Examples.gridquickfilter
{
    public partial class grid_tree : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = DataSourceUtil.GetTreeDataTable();
                Grid1.DataBind();
            }
        }
    }
}
