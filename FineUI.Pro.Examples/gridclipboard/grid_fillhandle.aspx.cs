using System;

namespace FineUI.Pro.Examples.gridclipboard
{
    public partial class grid_fillhandle : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = FillScheduleData.GetRows();
                Grid1.DataBind();
            }
        }
    }
}
