<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_selectrowcells.aspx.cs" Inherits="FineUI.Pro.Examples.gridrowheader.grid_selectrowcells" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>点击行号选中整行单元格</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单交接" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            EnableRowHeader="true" SelectCellsOnColumnHeaderClick="true" HighlightCellSelectionHeaders="true" EnableColumnLines="true" CellSelectionMode="Range" EnableCellCopy="true" ClickOnContextMenu="false"
            ShowSelectedRow="false" ShowSelectedCell="true" ShowSelectionMessage="true">
            <Listeners>
                <f:Listener Event="beforerowclick" Handler="cancelExampleGridRowClick" />
            </Listeners>
            <Columns>
                <f:RowNumberField ColumnID="OrderRowNumber" Width="64px" />
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="150px" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" />
            </Columns>
        </f:Grid>
        <br />
        <div style="display:flex; flex-direction:column;">
            <f:TextArea ID="txaCopyResult" runat="server" Label="粘贴结果" LabelAlign="Top"
                Width="530px" Height="145px" CssStyle="max-width:100%;" />
        </div>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>用左侧行号选中一笔订单的全部业务字段，复制到本页文本框供交接时核对。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>复制一整笔订单</h3>
            <ol>
                <li>单击<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单交接">订单交接</strong>的行号 <code>2</code>。<br />结果：选区从编号延伸到状态，一共五格；编号列保留前导零。</li>
                <li>在第二行的业务格上右击，选择<strong>复制选区</strong>，再到<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：文本框依次得到 <code>00118</code>、<code>3</code>、<code>苏州仓</code>、<code>等待复核</code>、<code>待复核</code>。五个字段以制表符分隔，行号不进入交接资料。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableRowHeader</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单交接">订单交接</strong>）：初始为 <code>true</code>，复用已声明、宽度为 <code>64</code> 的 <code>RowNumberField</code> 作为行头。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单交接">订单交接</strong>）：初始为 <code>Range</code>，点行号选中这笔订单的全部可见业务列。</li>
                <li><code>EnableCellCopy</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单交接">订单交接</strong>）：初始为 <code>true</code>，允许从正文菜单复制整行业务数据。</li>
            </ul>
        </section>
    </template>
</body>
</html>
