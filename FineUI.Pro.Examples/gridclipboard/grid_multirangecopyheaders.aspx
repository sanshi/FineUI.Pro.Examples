<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_multirangecopyheaders.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_multirangecopyheaders" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>多个选区共用一份表头</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单摘录" DataIDField="Id" IsFluid="true"
            ShowHeader="true" ShowBorder="true" EnableCellRangeSelection="true"
            ShowSelectedRow="false" ShowSelectedCell="true" ShowSelectionMessage="true" EnableCellCopy="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" />
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="135px" FieldType="Double" Renderer="Number" RendererArgument="N2" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="200px" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
            </Columns>
        </f:Grid>
        <br />
        <div style="display:flex; flex-direction:column;">
            <f:TextArea ID="txaCopyResult" Label="粘贴结果" LabelAlign="Top" runat="server"
                Width="520px" Height="130px" CssStyle="max-width:100%;" />
        </div>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>摘录不相邻订单的相同字段，复制一份表头，并按选取顺序交接数据。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-list" aria-hidden="true"></i>用一份表头摘录两笔订单</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单摘录">订单摘录</strong>中从第三笔订单编号 <code>00109</code> 拖到同一行的数量 <code>1</code>；按住 Ctrl（macOS 使用 ⌘），从第一笔编号 <code>00105</code> 拖到数量 <code>2</code>。<br />结果：选中两个不相邻的区域，每块都依次包含编号、数量。</li>
                <li>在选中的业务格上右击，选择<strong>复制（含表头）</strong>，然后在<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>中粘贴。<br />结果：首行是编号与数量，接着是 00109 与 1、00105 与 2。两个区域共用首行表头，订单按选取顺序排列。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableCellCopy</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单摘录">订单摘录</strong>）：初始为 <code>true</code>，按各块的列标识和顺序判断能否共用表头。</li>
                <li><code>EnableCellRangeSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单摘录">订单摘录</strong>）：初始为 <code>true</code>，可追加不相邻订单的字段。</li>
            </ul>
        </section>
    </template>
</body>
</html>
