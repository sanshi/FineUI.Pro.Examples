<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellpasteautosave.aspx.cs"
    Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellpasteautosave" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellPasteOrders.cs" />
    <title>粘贴后自动保存</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="订单明细" IsFluid="true" ShowBorder="true" ShowHeader="true" DataIDField="Id" runat="server"
            EnableRowSelection="false" EnableCellSelection="true" CellSelectionMode="Single"
            AllowCellEditing="true" ClicksToEdit="2" EnableCellPaste="true" EnableAfterEditEvent="true" OnAfterEdit="Grid1_AfterEdit">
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
        <f:Label ID="labResult" EncodeText="true" Text="保存结果：等待订单修改。" runat="server" />
        <br />
        <div style="display:flex; flex-direction:column; gap:12px;">
            <f:TextArea ID="txaPasteSource" Label="待粘贴的五笔订单" LabelAlign="Top" Readonly="true" runat="server"
                Width="520px" Height="150px" CssStyle="max-width:100%;" />
        </div>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>一次粘贴五笔订单，由结束编辑事件自动保存到当前会话，刷新页面仍可查看保存结果。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>粘贴五笔订单</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= txaPasteSource.ClientID %>' title="待粘贴的五笔订单">待粘贴的五笔订单</strong>文本框内全选并复制。<br />结果：剪贴板包含五行数据，每行依次为编号、数量、金额和备注。</li>
                <li>首次打开页面时，单击<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>第一行“编号”，按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：第一行编号变为 <code>00011</code>，第五行备注变为“合肥仓”。后台在一次回发中保存五笔订单的 20 个修改，<strong class="example-control-reference" data-example-control='<%= labResult.ClientID %>' title="保存结果">保存结果</strong>显示保存的订单数与单元格数。刷新页面后仍可看到新的编号和备注。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableCellPaste</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：初始为 <code>true</code>，可以从当前可编辑格向右、向下粘贴多行多列。</li>
                <li><code>OnAfterEdit</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单明细">订单明细</strong>）：绑定 <code>Grid1_AfterEdit</code>，一次粘贴处理一次完整的修改数据并重新绑定订单。</li>
            </ul>
        </section>
    </template>
</body>
</html>
