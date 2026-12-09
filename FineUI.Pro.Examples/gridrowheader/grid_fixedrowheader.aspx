<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_fixedrowheader.aspx.cs" Inherits="FineUI.Pro.Examples.gridrowheader.grid_fixedrowheader" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>固定行头</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单浏览" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            EnableRowHeader="true" SelectCellsOnColumnHeaderClick="true" HighlightCellSelectionHeaders="true" EnableColumnLines="true"
            CellSelectionMode="Range" ShowSelectedRow="false" ShowSelectedCell="true">
            <Listeners>
                <f:Listener Event="beforerowclick" Handler="cancelExampleGridRowClick" />
            </Listeners>
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="195px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="150px" FieldType="Int" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="235px" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" />
                <f:RenderField ColumnID="Customer" DataField="Customer" HeaderText="客户" Width="205px" />
                <f:RenderField ColumnID="Channel" DataField="Channel" HeaderText="渠道" Width="155px" />
                <f:RenderField ColumnID="Destination" DataField="Destination" HeaderText="配送地址" Width="255px" />
                <f:RenderField ColumnID="ShipDate" DataField="ShipDate" HeaderText="计划发运日" Width="180px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="265px" />
            </Columns>
        </f:Grid>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>浏览宽订单表时，用固定在左侧的行号对照交接备注。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>横向查看订单备注</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单浏览">订单浏览</strong>中找到左侧行号 <code>2</code>，将表格底部的横向滚动条拖到最右端。若当前已能显示所有列，先缩窄浏览器窗口。<br />结果：编号列移出左侧，行号仍固定在原处，可与本行的备注“等待复核”对照。</li>
                <li>点击第二行的备注<strong>等待复核</strong>。<br />结果：仅当前单元格进入选区，固定在左侧的行号 2 和备注列头同时高亮。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableRowHeader</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单浏览">订单浏览</strong>）：初始为 <code>true</code>，表格自动生成固定在左侧的行号。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单浏览">订单浏览</strong>）：初始为 <code>Range</code>，可以在横向滚动后选择单元格。</li>
            </ul>
        </section>
    </template>
</body>
</html>
