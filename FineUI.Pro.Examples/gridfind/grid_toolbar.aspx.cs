using System;

namespace FineUI.Pro.Examples.gridfind
{
    public partial class grid_toolbar : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = DataSourceUtil.GetDataTable();
                Grid1.DataBind();
            }
        }
    }
}
