<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellrangeselection.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellrangeselection" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>连续单元格选区</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单明细" DataIDField="Id" IsFluid="true" ShowHeader="true" ShowBorder="true" EnableCellSelection="true"
            CellSelectionMode="Range" EnableRowSelection="false" ShowSelectionMessage="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" />
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="135px" FieldType="Double" Renderer="Number" RendererArgument="N2" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="200px" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
            </Columns>
            <Listeners>
                <f:Listener Event="cellrangechange" Handler="onCellRangeChange" />
            </Listeners>
        </f:Grid>
        <br />
        <div role="status">
            <f:Label ID="labResult" Text="尚未选择单元格。" EncodeText="true" runat="server" />
        </div>
    </form>
    <script>
        const labResultClientID = '<%= labResult.ClientID %>';

        function onCellRangeChange(event) {
            const result = F(labResultClientID);
            const titles = {
                Code: '编号',
                Quantity: '数量',
                Amount: '金额',
                Remark: '备注',
                Warehouse: '仓库'
            };
            const selected = [];

            for (const range of this.getSelectedCellRanges()) {
                for (const rowId of range.rowIds) {
                    for (const columnId of range.columnIds) {
                        selected.push(rowId + ' / ' + titles[columnId]);
                    }
                }
            }

            if (!selected.length) {
                result.setText('尚未选择单元格。');
                return;
            }

            const anchor = this.getSelectedCell();
            result.setText('起选格：' + anchor[0] + ' / ' + titles[anchor[1]] +
                '。已选 ' + selected.length + ' 格：' + selected.join('、') + '。');
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在订单明细中框选一块连续的单元格，页面即时列出所选订单号和列名。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>框选并扩展选区</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单明细">订单明细</strong>从第三行“金额”拖至第一行“数量”。<br />结果：下方列出三条订单的数量和金额，共六格，起选格仍是订单 109 的金额。</li>
                <li>松开鼠标后单击第二行“数量”，结果收为一格。按住 Shift 按右方向键，结果增至该订单的数量和金额两格；继续按左方向键，结果收回一格。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单明细">订单明细</strong>）：初始为 <code>Range</code>，可从当前格扩展连续矩形。</li>
                <li><code>cellrangechange</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单明细">订单明细</strong>）：绑定到 <code>onCellRangeChange</code>，选区改变时在浏览器更新下方的单元格清单。</li>
            </ul>
        </section>
    </template>
</body>
</html>
