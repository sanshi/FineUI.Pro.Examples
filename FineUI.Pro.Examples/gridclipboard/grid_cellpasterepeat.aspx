<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellpasterepeat.aspx.cs"
    Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellpasterepeat" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>向选区重复粘贴</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="订单排班" IsFluid="true" ShowBorder="true" ShowHeader="true" DataIDField="Id" runat="server"

            AllowCellEditing="true" ClicksToEdit="2" EnableCellPaste="true" EnableCellSelection="true" CellSelectionMode="Range" EnableRowSelection="false">
            <Columns>
                <f:RenderField ColumnID="OrderNo" DataField="OrderNo" HeaderText="订单号" Width="115px" EnableColumnEdit="false" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="150px">
                    <Editor>
                        <f:TextBox ID="tbxWarehouse" Required="true" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Shift" DataField="Shift" HeaderText="班次" Width="140px">
                    <Editor>
                        <f:TextBox ID="tbxShift" Required="true" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Channel" DataField="Channel" HeaderText="渠道" Width="155px" EnableColumnEdit="false" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" EnableColumnEdit="false" />
            </Columns>
        </f:Grid>
        <br />
        <div style="display:flex; flex-direction:column; gap:12px;">
            <f:TextArea ID="txaWarehouseSource" Label="统一仓库" LabelAlign="Top" Readonly="true" runat="server"
                Width="520px" Height="66px" CssStyle="max-width:100%;" />
            <f:TextArea ID="txaShiftSource" Label="两行排班" LabelAlign="Top" Readonly="true" runat="server"
                Width="520px" Height="86px" CssStyle="max-width:100%;" />
        </div>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>把同一个仓库或两行班次填入选区，比较四行与三行选区接受两行数据时的结果。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>统一仓库</h3>
            <ol>
                <li>复制<strong class="example-control-reference" data-example-control='<%= txaWarehouseSource.ClientID %>' title="统一仓库">统一仓库</strong>中的“上海仓”，在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单排班">订单排班</strong>从第一行“仓库”拖到第四行“仓库”，按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：四笔订单的仓库都变为“上海仓”。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>按两行排班填入选区</h3>
            <ol>
                <li>复制<strong class="example-control-reference" data-example-control='<%= txaShiftSource.ClientID %>' title="两行排班">两行排班</strong>中的“早班”和“晚班”，从第一行“班次”拖到第四行“班次”并粘贴。<br />结果：四行依次显示早班、晚班、早班、晚班。</li>
                <li>刷新页面，从第一行“班次”拖到第三行“班次”，再次粘贴同样两行。<br />结果：第一、二行分别显示早班、晚班，第三、四行仍为待分配。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单排班">订单排班</strong>）：初始为 <code>Range</code>，可拖选或按住 Shift 扩展目标选区，选中的单元格会自动高亮。</li>
                <li><code>AllowCellEditing</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单排班">订单排班</strong>）：初始为 <code>true</code>，仓库和班次列配置了编辑器，订单号只读。</li>
                <li><code>EnableCellPaste</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单排班">订单排班</strong>）：初始为 <code>true</code>，源数据行数能整除选区行数时会重复填满。</li>
            </ul>
        </section>
    </template>
</body>
</html>
