<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_customitems.aspx.cs" Inherits="FineUI.Pro.Examples.gridcellmenu.grid_customitems" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>自定义右键菜单项</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单交接" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id" EnableCellCopy="true"
            EnableCellSelection="true" CellSelectionMode="Range" CellContextMenuItemsFunction="orderMenuItems">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="150px" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" />
            </Columns>
        </f:Grid>
        <br />
        <f:Grid ID="Grid2" runat="server" Title="订单详情查询" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id" EnableCellSelection="false"
            EnableRowSelection="true" CellContextMenuItemsFunction="orderMenuItems">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="150px" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" />
            </Columns>
        </f:Grid>
        <br />
        <f:Label ID="labDetails" runat="server" EncodeText="true" Text="订单详情：请从订单的右键菜单查看详情。" />
    </form>
    <script>
        const labDetailsClientID = '<%= labDetails.ClientID %>';

        function orderMenuItems(context) {
            const grid = this;
            const details = {
                text: '查看订单详情',
                handler: function() {
                    // 复制仍按整块选区处理，订单详情取实际右击的行，例如框两行后在第二行右击。
                    const code = grid.getCellValue(context.rowId, 'Code');
                    const warehouse = grid.getCellValue(context.rowId, 'Warehouse');
                    F(labDetailsClientID).setValue('订单详情：' + code + '，仓库：' + warehouse + '。');
                }
            };

            if (context.defaultItems.length === 0) {
                return [details];
            }
            return [...context.defaultItems, '-', details];
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>为订单添加“查看订单详情”，分别演示在复制命令后追加业务项，以及关闭单元格选择后从正文打开业务菜单。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>按实际右击的订单显示详情</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单交接">订单交接</strong>单击第一行编号，按住 Shift
                    单击第二行数量。<br />结果：选区覆盖两行两列。</li>
                <li>在选区内右击第二行数量，选择<strong>查看订单详情</strong>。<br />结果：<strong class="example-control-reference" data-example-control='<%= labDetails.ClientID %>'
                        title="订单详情">订单详情</strong>显示“订单详情：00118，仓库：苏州仓。”；再次在选区内右击仍可复制四格。</li>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid2.ClientID %>'
                        title="订单详情查询">订单详情查询</strong>右击第三行的<strong>仓库</strong>。表格选中第三行，仓库单元格没有单独的选中高亮，菜单只显示<strong>查看订单详情</strong>。</li>
                <li>选择<strong>查看订单详情</strong>，浏览器直接将结果更新为“订单详情：00109，仓库：杭州仓。”。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>CellContextMenuItemsFunction</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单交接">订单交接</strong>、<strong class="example-control-reference" data-example-control='<%= Grid2.ClientID %>'
                        title="订单详情查询">订单详情查询</strong>）：均引用 <code>orderMenuItems</code>，用实际右击的行号生成业务命令，并按当前可用命令决定是否追加分隔线。</li>
                <li><code>EnableCellSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单交接">订单交接</strong>、<strong class="example-control-reference" data-example-control='<%= Grid2.ClientID %>'
                        title="订单详情查询">订单详情查询</strong>）：订单交接初始为 <code>true</code>，可框选单元格。订单详情查询初始为 <code>false</code>，只选中行，右击正文格仍可打开业务菜单。</li>
                <li><code>EnableCellCopy</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单交接">订单交接</strong>）：初始为 <code>true</code>，在业务项之前提供复制命令。</li>
            </ul>
        </section>
    </template>
</body>
</html>
