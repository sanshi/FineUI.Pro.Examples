<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellpastefromexcel.aspx.cs"
    Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellpastefromexcel" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>从 Excel 粘贴数据</title>
    <meta name="sourcefiles" content="~/gridclipboard/CellPasteOrders.cs" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="订单明细" IsFluid="true" ShowBorder="true" ShowHeader="true" DataIDField="Id" runat="server"
            EnableRowSelection="false" EnableCellSelection="true" CellSelectionMode="Single"
            AllowCellEditing="true" ClicksToEdit="2" EnableCellPaste="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="110px">
                    <Editor>
                        <f:TextBox ID="tbxCode" Required="true" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="100px" FieldType="Int">
                    <Editor>
                        <f:NumberBox ID="nbxQuantity" Required="true" NoDecimal="true" MinValue="1" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="125px" FieldType="Double" Renderer="Number" RendererArgument="N2">
                    <Editor>
                        <f:NumberBox ID="nbxAmount" Required="true" MinValue="0" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="170px">
                    <Editor>
                        <f:TextBox ID="tbxRemark" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Channel" DataField="Channel" HeaderText="渠道" Width="155px" EnableColumnEdit="false" />
            </Columns>
        </f:Grid>
        <br />
        <div style="display:flex; flex-direction:column; gap:12px;">
            <f:TextArea ID="txaPasteSource" Label="待粘贴的订单明细" LabelAlign="Top" Readonly="true" runat="server"
                Width="520px" Height="106px" CssStyle="max-width:100%;" />
        </div>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>从 Excel 或页面上的示例文本复制三笔订单，一次填入编号、数量、金额和备注。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>从起选格粘贴三笔订单</h3>
            <ol>
                <li>全选并复制<strong class="example-control-reference" data-example-control='<%= txaPasteSource.ClientID %>' title="待粘贴的订单明细">待粘贴的订单明细</strong>中的三行，或从 Excel 复制相同的四列。单击<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>第一行“编号”，按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：前三行的编号依次为 <code>00123</code>、<code>00124</code>、<code>00125</code>，第一行金额显示 <code>1,234.50</code>。</li>
                <li>再次复制这三行，单击第七行“编号”并粘贴。<br />结果：第七、八行分别显示 <code>00123</code> 和 <code>00124</code>，表格底部提示「已更新 8 格，另有 4 格超出本页。」，表格仍有八行。这些修改在浏览器内完成，刷新后恢复初始订单。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>AllowCellEditing</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：初始为 <code>true</code>，编号、数量、金额和备注各自配置了编辑器，才能接收粘贴值。</li>
                <li><code>EnableCellPaste</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：初始为 <code>true</code>，从单击的格子向右、向下写入剪贴板数据。</li>
            </ul>
        </section>
    </template>
</body>
</html>
