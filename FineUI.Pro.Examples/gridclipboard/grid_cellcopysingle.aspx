<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellcopysingle.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellcopysingle" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>复制单个单元格</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单查询" DataIDField="Id" IsFluid="true"
            ShowHeader="true" ShowBorder="true" EnableCellRangeSelection="false"
            ShowSelectedRow="false" ShowSelectedCell="true" ShowSelectionMessage="true" EnableCellCopy="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="200px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int" />
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="132px" FieldType="Double" Renderer="Number" RendererArgument="N2" />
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
            <p>在订单查询中单击一格即可复制订单编号，粘贴到本页后可以核对编号的前导零。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>把查询到的编号贴入文本框</h3>
            <ol>
                <li>单击<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单查询">订单查询</strong>第一行“编号”中的 <code>00105</code>，按 Ctrl+C（macOS 使用 ⌘C）。<br />结果：当前单元格被选中，剪贴板中只含这一个编号。</li>
                <li>单击<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>，按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：文本框显示 <code>00105</code>，两个前导零都保留。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableCellCopy</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单查询">订单查询</strong>）：初始为 <code>true</code>，复制当前单元格的显示文本。</li>
                <li><code>EnableCellRangeSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单查询">订单查询</strong>）：初始为 <code>false</code>，每次操作只选中一个单元格。</li>
            </ul>
        </section>
    </template>
</body>
</html>
