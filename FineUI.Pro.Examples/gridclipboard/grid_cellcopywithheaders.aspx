<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellcopywithheaders.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellcopywithheaders" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>复制选区（含表头）</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="发货交接" DataIDField="Id" IsFluid="true" ShowHeader="true" ShowBorder="true" EnableCellSelection="true"
            CellSelectionMode="Range" EnableRowSelection="false" ShowSelectionMessage="true" EnableCellCopy="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="200px" />
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="132px" FieldType="Double" Renderer="Number" RendererArgument="N2" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
            </Columns>
        </f:Grid>
        <br />
        <f:Button ID="btnCopyHandover" Text="复制交接单（含表头）" ClickHandler="onCopyHandoverClick" runat="server" />
        <br />
        <f:TextArea ID="txaCopyResult" Label="粘贴结果" LabelAlign="Top" runat="server" Width="520px" Height="130px" />
    </form>
    <script>
        const Grid1ClientID = '<%= Grid1.ClientID %>';

        function onCopyHandoverClick(event) {
            const grid = F(Grid1ClientID);
            if (!grid.getSelectedCellRanges().length) {
                F.notify({
                    message: '请先选择要交接的单元格。',
                    target: '_self'
                });
                return;
            }

            grid.copySelectedCells(true);
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>用发货交接表的专用按钮，把所选订单连同编号、数量和备注的列标题一次交给收货同事。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>制作两笔订单的交接清单</h3>
            <ol>
                <li>初次打开时，直接点击<strong class="example-control-reference" data-example-control='<%= btnCopyHandover.ClientID %>'
                        title="复制交接单（含表头）">复制交接单（含表头）</strong>。<br />结果：本页提示“请先选择要交接的单元格。”</li>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="发货交接">发货交接</strong>从第一行“编号”拖至第二行“备注”，再点击<strong class="example-control-reference"
                        data-example-control='<%= btnCopyHandover.ClientID %>' title="复制交接单（含表头）">复制交接单（含表头）</strong>。<br />结果：剪贴板包含表头和选中的两笔订单。</li>
                <li>单击<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>，按 Ctrl+V（macOS
                    使用 ⌘V）。<br />结果：第一行是编号、数量、备注；第二行含 <code>00105</code>、<code>2</code> 和“分批发货”，第三行含 <code>00118</code>、<code>3</code> 和空备注。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="发货交接">发货交接</strong>）：初始为 <code>Range</code>，可框选要交接的订单及字段。</li>
                <li><code>EnableCellCopy</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="发货交接">发货交接</strong>）：初始为 <code>true</code>，交接按钮可调用浏览器端的 <code>copySelectedCells(true)</code>，把所选列的标题一同写入剪贴板。</li>
            </ul>
        </section>
    </template>
</body>
</html>
