using System;

namespace FineUI.Pro.Examples.gridfind
{
    public partial class grid_titletool : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PageManager1.RequireModules(ClientModule.GridFind);
                Grid1.DataSource = DataSourceUtil.GetDataTable();
                Grid1.DataBind();
            }
        }
    }
}
