<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellrangepostback.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellrangepostback" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>后台读取当前选区</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单明细" DataIDField="Id" IsFluid="true"
            ShowHeader="true" ShowBorder="true" EnableCellRangeSelection="true"
            ShowSelectedRow="false" ShowSelectionMessage="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" />
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="135px" FieldType="Double" Renderer="Number" RendererArgument="N2" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="200px" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
            </Columns>
        </f:Grid>
        <br />
        <f:Button ID="btnReadSelection" runat="server" Text="后台读取选区" OnClick="btnReadSelection_Click" />
        <br />
        <f:Label ID="labResult" runat="server" Text="读取结果：尚未读取选区。" EncodeText="true" />
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>框选订单后用表格外的按钮提交选区，显示后台实际收到的起选格、行 ID 和列 ID。追加了其他选区时，本页显示最近活动块的位置，并提示其余选区的数量。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-refresh" aria-hidden="true"></i>提交并读取选区</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>单击第三行“金额”，按住 Shift 单击第一行“数量”。<br />结果：得到三行两列的选区。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= btnReadSelection.ClientID %>' title="后台读取选区">后台读取选区</strong>，<strong class="example-control-reference" data-example-control='<%= labResult.ClientID %>' title="读取结果">读取结果</strong>显示起选格为 <code>109 / Amount</code>，行依次为 <code>105、118、109</code>，列依次为 <code>Quantity、Amount</code>。服务器读取的是位置，单元格内容无需上送。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableCellRangeSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：初始为 <code>true</code>，可从当前格扩展连续矩形。</li>
                <li><code>SelectedCellRanges</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：回发时读取选区列表，每块按画面顺序记录行 ID 和列 ID。</li>
            </ul>
        </section>
    </template>
</body>
</html>
