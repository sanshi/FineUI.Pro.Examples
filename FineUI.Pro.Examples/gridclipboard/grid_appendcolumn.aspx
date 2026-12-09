<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_appendcolumn.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_appendcolumn" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>追加整列到选区</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单字段对照" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            CellSelectionMode="Multiple" EnableHeaderMenuCellSelection="true"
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
            <p>在已有数量选区上追加整列仓库，核对两个字段后再切换为只查看仓库。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-list" aria-hidden="true"></i>在已有选区追加一个字段</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单字段对照">订单字段对照</strong>的数量列标题打开菜单，选择<strong>选中本列单元格</strong>。<br />结果：本页八笔订单的数量高亮。</li>
                <li>打开仓库列标题菜单，选择<strong>追加选中本列单元格</strong>。<br />结果：八个仓库格与原有数量一起高亮，底部显示共 16 格。</li>
                <li>再次打开仓库列菜单，选择<strong>选中本列单元格</strong>。<br />结果：已整列选中的仓库无需再次追加，替换后仅保留八个仓库格。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableHeaderMenuCellSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单字段对照">订单字段对照</strong>）：初始为 <code>true</code>，列菜单提供整列选择；已有选区且本列尚未选齐时也可追加。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单字段对照">订单字段对照</strong>）：初始为 <code>Multiple</code>，按当前页的业务行保留各字段的选区。</li>
            </ul>
        </section>
    </template>
</body>
</html>
