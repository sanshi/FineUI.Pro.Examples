using System;

namespace FineUI.Pro.Examples.datalist
{
    public partial class datalist_item_renderer : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var project = new DataListItem("库存盘点", "stock");
                project.Attributes["data-summary"] = "核对仓库数量";
                project.Attributes["data-status"] = "进行中";
                DataListProjects.Items.Add(project);
            }
        }
    }
}
