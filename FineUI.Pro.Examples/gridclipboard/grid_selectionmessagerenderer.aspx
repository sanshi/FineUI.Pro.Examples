<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_selectionmessagerenderer.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_selectionmessagerenderer" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>自定义选择提示</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单明细" DataIDField="Id" IsFluid="true"
            ShowHeader="true" ShowBorder="true" EnableCellSelection="true" CellSelectionMode="Range" EnableCellRangeStatistics="true"
            SelectionMessageRendererFunction="renderOrderStatistics"
            EnableRowSelection="false" ShowSelectionMessage="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" FieldType="Int" HeaderText="数量" Width="85px" />
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="135px" FieldType="Double" Renderer="Number" RendererArgument="N2" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="200px" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
            </Columns>
        </f:Grid>
    </form>
    <script>
        function renderOrderStatistics(_rowCount, selection) {
            if (!selection?.cellCount) {
                return '';
            }

            const cells = '选区 ' + selection.cellCount + ' 格，' + selection.numericCount + ' 个数值';
            // 选中纯文本时也报告格数。有数值时，展示合计和平均值，最多保留两位小数。
            if (selection.average === null) {
                return cells;
            }
            const sum = F.formatNumber(selection.sum, 'F2', { trimZero: true });
            const average = F.formatNumber(selection.average, 'F2', { trimZero: true });
            return cells + '，合计 ' + sum + '，平均 ' + average;
        }
    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>用自定义提示展示订单选区的格数、数值个数、合计和平均值。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>查看选区的自定义统计</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>中单击 <code>00109</code> 的数量，再按住 Shift 单击 <code>00153</code> 的金额。<br />结果：底部显示“选区 8 格，6 个数值，合计 909.5，平均 151.58”。</li>
                <li>单击 <code>00142</code> 的备注。<br />结果：底部显示“选区 1 格，0 个数值”。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>SelectionMessageRendererFunction</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：初始为 <code>renderOrderStatistics</code>，从第二个参数读取格数、数值个数、合计和平均值。合计和平均值显示时最多保留两位小数，纯文本选区只显示计数。</li>
                <li><code>EnableRowSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：初始为 <code>false</code>，关闭行选择，点击正文只选格。</li>
            </ul>
        </section>
    </template>
</body>
</html>
