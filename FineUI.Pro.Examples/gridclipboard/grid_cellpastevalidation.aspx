<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_cellpastevalidation.aspx.cs"
    Inherits="FineUI.Pro.Examples.gridclipboard.grid_cellpastevalidation" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>粘贴前整批校验</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="库存盘点" IsFluid="true" ShowBorder="true" ShowHeader="true" DataIDField="Id" runat="server" EnableRowSelection="false"
            EnableCellSelection="true" CellSelectionMode="Single" AllowCellEditing="true" ClicksToEdit="2" EnableCellPaste="true">
            <Columns>
                <f:RenderField ColumnID="Product" DataField="Product" HeaderText="商品" Width="120px" EnableColumnEdit="false" />
                <f:RenderField ColumnID="Counted" DataField="Counted" HeaderText="实盘数量" Width="110px" FieldType="Int">
                    <Editor>
                        <f:NumberBox ID="nbxCounted" Required="true" NoDecimal="true" MinValue="0" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Book" DataField="Book" HeaderText="账面数量" Width="110px" FieldType="Int" EnableColumnEdit="false" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="160px">
                    <Editor>
                        <f:TextBox ID="tbxRemark" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Location" DataField="Location" HeaderText="库区" Width="110px" EnableColumnEdit="false" />
            </Columns>
        </f:Grid>
        <br />
        <f:Button ID="btnUndoPaste" Text="撤销粘贴" ClickHandler="onUndoPasteClick" CssClass="marginr" runat="server" />
        <f:Button ID="btnRedoPaste" Text="重做粘贴" ClickHandler="onRedoPasteClick" runat="server" />
        <br />
        <div style="display:flex; flex-direction:column; gap:12px;">
            <f:TextArea ID="txaInvalidSource" Label="有误的盘点数据" LabelAlign="Top" Readonly="true" runat="server" Width="520px" Height="106px"
                CssStyle="max-width:100%;" />
            <f:TextArea ID="txaValidSource" Label="正确的盘点数据" LabelAlign="Top" Readonly="true" runat="server" Width="520px" Height="106px"
                CssStyle="max-width:100%;" />
        </div>
    </form>
    <script>
        const Grid1ClientID = '<%= Grid1.ClientID %>';

        function onUndoPasteClick(event) {
            F(Grid1ClientID).undoCellPaste();
        }

        function onRedoPasteClick(event) {
            F(Grid1ClientID).redoCellPaste();
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在库存盘点中一次核对三项实盘数量和备注，保留账面数量，并按整次粘贴撤销或恢复。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>校验这一批盘点数据</h3>
            <ol>
                <li>全选并复制<strong class="example-control-reference" data-example-control='<%= txaInvalidSource.ClientID %>'
                        title="有误的盘点数据">有误的盘点数据</strong>，单击<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="库存盘点">库存盘点</strong>第一行“实盘数量”，按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：第三行的 <code>三件</code> 不是整数。表格底部提示 <code>第 3
                        行「实盘数量」的值无效，本次操作未改动数据。</code> 三项实盘数量仍为 <code>10、20、30</code>，备注仍为待复核。</li>
                <li>复制<strong class="example-control-reference" data-example-control='<%= txaValidSource.ClientID %>'
                        title="正确的盘点数据">正确的盘点数据</strong>，再次单击第一行“实盘数量”并粘贴。<br />结果：实盘数量变为 <code>11、19、28</code>，备注分别变为一号货架、二号货架、三号货架。中间一列的 <code>999</code>
                    落在只读的账面数量列，原值 <code>12、21、31</code> 保留。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-refresh" aria-hidden="true"></i>撤销并恢复本次盘点</h3>
            <ol>
                <li>点击<strong class="example-control-reference" data-example-control='<%= btnUndoPaste.ClientID %>'
                        title="撤销粘贴">撤销粘贴</strong>。<br />结果：三项实盘数量和备注一起恢复到粘贴前的内容。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= btnRedoPaste.ClientID %>'
                        title="重做粘贴">重做粘贴</strong>。<br />结果：三项实盘数量和货架备注一起恢复到正确数据粘贴后的内容。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>AllowCellEditing</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="库存盘点">库存盘点</strong>）：初始为 <code>true</code>，实盘数量使用非负整数编辑器，备注使用文本编辑器。</li>
                <li><code>EnableCellPaste</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="库存盘点">库存盘点</strong>）：初始为 <code>true</code>，全部可写格验证通过后才会写入这一批数据。</li>
            </ul>
        </section>
    </template>
</body>
</html>
