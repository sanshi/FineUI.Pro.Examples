using System;

namespace FineUI.Pro.Examples.gridquickfilter
{
    public partial class grid_external : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PageManager1.RequireModules(ClientModule.GridQuickFilter);
                Grid1.DataSource = Student.GetStudents();
                Grid1.DataBind();
            }
        }
    }
}
