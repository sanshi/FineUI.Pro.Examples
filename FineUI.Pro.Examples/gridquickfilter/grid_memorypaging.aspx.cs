using System;

namespace FineUI.Pro.Examples.gridquickfilter
{
    public partial class grid_memorypaging : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Grid1.DataSource = Student.GetStudents();
                Grid1.DataBind();
            }
        }
    }
}
