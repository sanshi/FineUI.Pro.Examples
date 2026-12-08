using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.IO;

namespace FineUI.Pro.Examples.grid
{
    public partial class grid_rowexpander_grid_rowexpander : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 明细表在浏览器中创建，先登记其网址数据源。
            PageManager1.RequireModules(ClientModule.GridDataUrl);
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        #region BindGrid

        private void BindGrid()
        {
            DataTable table = DataSourceUtil.GetDataTable();

            Grid1.DataSource = table;
            Grid1.DataBind();

        }

        #endregion


    }
}
