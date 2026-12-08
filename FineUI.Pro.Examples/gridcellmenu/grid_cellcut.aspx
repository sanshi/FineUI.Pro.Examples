<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellcut.aspx.cs" Inherits="FineUI.Pro.Examples.gridcellmenu.grid_cellcut" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>剪切单元格</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="配送调整" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            ShowSelectedCell="true" ShowSelectedRow="false" EnableCellRangeSelection="true"
            AllowCellEditing="true" ClicksToEdit="2" EnableCellCut="true"
            EnableCellPaste="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" EnableColumnEdit="false" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int">
                    <Editor>
                        <f:NumberBox ID="nbxQuantity" Required="true" NoDecimal="true" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px">
                    <Editor>
                        <f:TextBox ID="tbxWarehouse" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="150px">
                    <Editor>
                        <f:TextBox ID="tbxRemark" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" EnableColumnEdit="false" />
            </Columns>
        </f:Grid>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在订单之间移动仓库和备注，用正文菜单逐步撤销和重做剪切、粘贴。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>移动两格配送资料</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="配送调整">配送调整</strong>单击第一行仓库“上海仓”，按住 Shift 单击同一行备注“分批发货”，右击选区并选择<strong>剪切</strong>。<br />结果：成功写入系统剪贴板后，两格清空。</li>
                <li>右击第二行仓库“苏州仓”并选择<strong>粘贴</strong>。<br />结果：第二行变为“上海仓”和“分批发货”。浏览器阻止读取时，保持目标格选中并使用 Ctrl+V（macOS 使用 ⌘V）。</li>
                <li>在第二行仓库上右击，依次使用<strong>撤销粘贴</strong>和<strong>撤销剪切</strong>，每次重新打开菜单。<br />结果：先恢复第二行，再恢复第一行。按相反顺序选择<strong>重做剪切</strong>、<strong>重做粘贴</strong>，可重现这次移动。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>核对只读编号和必填数量</h3>
            <ul>
                <li>从第一行编号框选到同一行备注，右击选区。<br />结果：只读编号和必填数量不能清空，这一整块无法剪切，仓库和备注也会保留。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableCellCut</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="配送调整">配送调整</strong>）：初始为 <code>true</code>，允许整块剪切通过编辑和清空校验的格。</li>
                <li><code>EnableCellPaste</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="配送调整">配送调整</strong>）：初始为 <code>true</code>，与剪切共用本表的操作历史。</li>
                <li><code>AllowCellEditing</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="配送调整">配送调整</strong>）：初始为 <code>true</code>，仓库和备注可清空，编号为只读，数量必须填写。</li>
            </ul>
        </section>
    </template>
</body>
</html>
