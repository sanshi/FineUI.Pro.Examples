<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellcopyrange.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellcopyrange" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>复制连续选区</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单明细" DataIDField="Id" IsFluid="true"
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
            <p>将订单中的一个金额或一块带列标题的数据复制到本页文本框，查看粘贴的实际内容。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>复制金额</h3>
            <ol>
                <li>单击<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>第一行“金额”，按 Ctrl+C（macOS 使用 ⌘C）。<br />结果：剪贴板取得该格显示的金额。</li>
                <li>单击<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>，按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：文本框显示 <code>1,234.50</code>。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>复制带列标题的数据</h3>
            <ol>
                <li>从第一行“数量”拖至第二行“金额”，在选区内右击并选择<strong>复制（含表头）</strong>。<br />结果：复制两列标题与两笔订单的数据。</li>
                <li>在<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>中全选原内容并粘贴。<br />结果：第一行是数量和金额，后两行是两笔订单的数值，列之间为制表符。使用快捷键复制选区时只包含数据行。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableCellCopy</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：初始为 <code>true</code>，允许用快捷键或正文菜单复制显示文本。</li>
                <li><code>EnableCellRangeSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：初始为 <code>true</code>，允许拖选后一次复制多行多列。</li>
            </ul>
        </section>
    </template>
</body>
</html>
