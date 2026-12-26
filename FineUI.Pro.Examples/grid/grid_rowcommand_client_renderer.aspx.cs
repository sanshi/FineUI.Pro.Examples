using System;

namespace FineUI.Pro.Examples.grid
{
    public partial class grid_rowcommand_client_renderer : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = new[]
                {
                    new { Id = "M01", Name = "密封圈" },
                    new { Id = "M02", Name = "伺服电机" }
                };
                Grid1.DataBind();
            }
        }

    }
}
