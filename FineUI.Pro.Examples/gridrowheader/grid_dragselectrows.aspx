<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_dragselectrows.aspx.cs" Inherits="FineUI.Pro.Examples.gridrowheader.grid_dragselectrows" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>拖动行号选择连续多行</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="发运队列" IsFluid="true" Height="260px" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            EnableRowHeader="true" SelectCellsOnColumnHeaderClick="true" HighlightCellSelectionHeaders="true" EnableColumnLines="true" CellSelectionMode="Range"
            ShowSelectedRow="false" ShowSelectedCell="true" ShowSelectionMessage="true">
            <Listeners>
                <f:Listener Event="beforerowclick" Handler="cancelExampleGridRowClick" />
            </Listeners>
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="150px" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" />
            </Columns>
        </f:Grid>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>从连续的发运订单中拖选整行，在同一批次中核对所有业务字段。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-expand" aria-hidden="true"></i>上下拖选同一批订单</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="发运队列">发运队列</strong>中按住行号 <code>2</code>，向下拖到行号 <code>3</code> 后放开。<br />结果：这两笔订单的编号、数量、仓库、备注和状态一起高亮，底部显示选中了 10 个单元格。</li>
                <li>从行号 <code>3</code> 向上拖到行号 <code>1</code> 后放开。<br />结果：选区替换为第 1 至第 3 笔订单，底部格数变成 15。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-down" aria-hidden="true"></i>继续选择下方订单</h3>
            <ol>
                <li>从当前可见行的行号开始拖动，按住鼠标并停在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="发运队列">发运队列</strong>正文的下边缘。<br />结果：表格向下滚动，后续订单进入选区。松开鼠标后停在当前批次。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableRowHeader</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="发运队列">发运队列</strong>）：初始为 <code>true</code>，最左侧行号是整批选择的起点。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="发运队列">发运队列</strong>）：初始为 <code>Range</code>，一次拖动生成覆盖连续订单和全部可见业务列的矩形。</li>
                <li><code>ShowSelectionMessage</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="发运队列">发运队列</strong>）：初始为 <code>true</code>，在底部显示当前选中的业务格数。</li>
            </ul>
        </section>
    </template>
</body>
</html>
