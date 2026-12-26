using System;

namespace FineUI.Pro.Examples.grid
{
    public partial class grid_rowcommand_with_content : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = new[]
                {
                    new { Id = "M01", Name = "密封圈", Quantity = 12, Remark = "", Spec = "32 mm", Unit = "件" },
                    new { Id = "M02", Name = "", Quantity = 0, Remark = "", Spec = "", Unit = "套" },
                    new { Id = "M03", Name = "伺服电机", Quantity = 2, Remark = "", Spec = "750 W", Unit = "台" }
                };
                Grid1.DataBind();
            }
        }

    }
}
