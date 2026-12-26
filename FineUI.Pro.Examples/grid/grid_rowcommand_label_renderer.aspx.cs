using System;

namespace FineUI.Pro.Examples.grid
{
    public partial class grid_rowcommand_label_renderer : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = new[]
                {
                    new { Id = "00151", Name = "密封圈", Code = "00151" },
                    new { Id = "00152", Name = "伺服电机", Code = "00152" }
                };
                Grid1.DataBind();
            }
        }

    }
}
