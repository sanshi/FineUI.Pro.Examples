<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_selectcolumn.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_selectcolumn" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>选中本列单元格</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单字段核对" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            EnableCellRangeSelection="true" EnableColumnCellSelection="true"
            ShowSelectedRow="false" ShowSelectedCell="true" ShowSelectionMessage="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="150px" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" />
            </Columns>
        </f:Grid>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>从业务列的列标题菜单一次选中当前页该字段的数据，方便核对订单数量或发运仓库。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-list" aria-hidden="true"></i>核对一个字段</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单字段核对">订单字段核对</strong>中将鼠标移到<strong>数量</strong>列标题，展开该列的菜单并选择<strong>选中本列单元格</strong>。<br />结果：整列数量高亮，底部显示已选择 8 个单元格。</li>
                <li>展开<strong>仓库</strong>列的菜单，再选<strong>选中本列单元格</strong>。<br />结果：原数量选区替换为本页八个仓库格。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableColumnCellSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单字段核对">订单字段核对</strong>）：初始为 <code>true</code>，在可选择的业务列菜单中提供“选中本列单元格”。</li>
                <li><code>EnableCellRangeSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单字段核对">订单字段核对</strong>）：初始为 <code>true</code>，一次选择形成仅含当前字段的单元格选区。</li>
            </ul>
        </section>
    </template>
</body>
</html>
