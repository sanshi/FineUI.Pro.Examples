<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_multirangestatistics.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_multirangestatistics" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>不连续选区统计</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单差异核对" DataIDField="Id" IsFluid="true"
            ShowHeader="true" ShowBorder="true" EnableCellSelection="true" CellSelectionMode="Multiple" EnableRowSelection="false" EnableCellRangeStatistics="true"
 ShowSelectionMessage="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" FieldType="Int" HeaderText="数量" Width="85px" />
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="135px" FieldType="Double" Renderer="Number" RendererArgument="N2" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="200px" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
            </Columns>
        </f:Grid>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>核对不同订单的差异时，挑出要比较的数量和金额，剔除无关格后立即查看合计及平均值。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>从数量选区剔除一笔订单，再追加金额</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单差异核对">订单差异核对</strong>中，从第一行数量 <code>2</code> 拖至第三行数量 <code>1</code>。<br />结果：三笔的数量为 2、3、1，底部显示已选择 3 个单元格，合计 6，平均 2。</li>
                <li>按住 Ctrl（macOS 使用 ⌘）单击第二行数量 <code>3</code>。<br />结果：中间一格退出选区，保留第一行和第三行的数量，底部显示 2 格，合计 3，平均 1.5。</li>
                <li>继续按住同一修饰键，单击第三行金额 <code>240.00</code>。<br />结果：金额作为追加的一格计入统计，底部显示 3 格，合计 243，平均 81。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单差异核对">订单差异核对</strong>）：初始为 <code>Multiple</code>，使用 Ctrl 或 ⌘ 追加及移除所点的格。</li>
                <li><code>EnableCellRangeStatistics</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单差异核对">订单差异核对</strong>）：初始为 <code>true</code>，对所有选区内实际选中的数值求和并计算平均值。</li>
            </ul>
        </section>
    </template>
</body>
</html>
