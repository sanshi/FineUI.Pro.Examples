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
            EnableRowHeader="true" EnableColumnLines="true"
            ShowSelectedRow="true">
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
    <template id="example-description">
        <section aria-label="页面描述">
            <p>浏览宽订单表时，用固定在左侧的行号对照交接备注，并按原有方式选择订单记录。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>横向查看订单备注</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单浏览">订单浏览</strong>中找到左侧行号 <code>2</code>，将表格底部的横向滚动条拖到最右端。若当前已能显示所有列，先缩窄浏览器窗口。<br />结果：编号列移出左侧，行号仍固定在原处，可与本行的备注“等待复核”对照。</li>
                <li>单击左侧行号 <code>2</code>。<br />结果：第二笔订单成为选中记录，整行高亮。表格没有开启单元格选区。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableRowHeader</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单浏览">订单浏览</strong>）：初始为 <code>true</code>，表格自动生成固定在左侧的行号。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单浏览">订单浏览</strong>）：初始为 <code>Single</code>，点行号沿用普通行的记录选择规则。</li>
            </ul>
        </section>
    </template>
</body>
</html>
