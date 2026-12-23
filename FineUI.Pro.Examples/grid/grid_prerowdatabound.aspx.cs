using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;

namespace FineUI.Pro.Examples.grid
{
    public partial class grid_prerowdatabound : PageBase
    {
        protected void Page_Load(object sender, EventArgs e)
        {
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

        #region Events

        private static bool CanEditRow(DataRowView row)
        {
            return Convert.ToInt32(row["EntranceYear"]) >= 2004;
        }

        protected void Grid1_PreRowDataBound(object sender, GridPreRowEventArgs e)
        {
            DataRowView row = (DataRowView)e.DataItem;
            bool enabled = CanEditRow(row);

            // 每行渲染前都重新设置按钮，避免上一行禁用后影响下一行。
            ((LinkButtonField)Grid1.FindColumn("lbfAction1")).Enabled = enabled;
            ((LinkButtonField)Grid1.FindColumn("lbfAction2")).Enabled = enabled;

            HyperLinkField linkField = (HyperLinkField)Grid1.FindColumn("hlMajor");
            linkField.DataTextFormatString = "{0} (" + row["EntranceYear"].ToString() + ")";
        }

        protected void Grid1_RowDataBound(object sender, GridRowEventArgs e)
        {
            // RenderCheckField 在浏览器绘制。只禁用早于 2004 年的单元格，不修改整列。
            if (!CanEditRow((DataRowView)e.DataItem))
            {
                e.SetCellCssClass("cbxAtSchool", "f-state-disabled f-grid-cell-uneditable");
            }
        }

        protected void Grid1_RowCommand(object sender, GridCommandEventArgs e)
        {
            if (e.CommandName == "Action1" || e.CommandName == "Action2")
            {
                labResult.Text = String.Format("你点击了第 {0} 行，第 {1} 列，行命令是 {2}", e.RowIndex + 1, e.ColumnIndex + 1, e.CommandName);
            }
        }

        #endregion

    }
}
