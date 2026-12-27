<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_multirangepostback.aspx.cs" Inherits="FineUI.Pro.Examples.gridclipboard.grid_multirangepostback" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/CellRangeOrders.cs" />
    <title>后台读取全部选区</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="订单复核任务" DataIDField="Id" IsFluid="true" ShowHeader="true" ShowBorder="true" EnableCellSelection="true"
            CellSelectionMode="Multiple" EnableRowSelection="false" EnableColumnHeaderCellSelection="true" ShowSelectionMessage="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" />
                <f:RenderField ColumnID="Amount" DataField="Amount" HeaderText="金额" Width="135px" FieldType="Double" Renderer="Number" RendererArgument="N2" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="200px" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
            </Columns>
        </f:Grid>
        <br />
        <f:Button ID="btnReadSelection" runat="server" Text="后台读取复核任务" OnClick="btnReadSelection_Click" />
        <br />
        <f:Label ID="labResult" runat="server" Text="读取结果：尚未读取选区。" />
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>把分散在不同订单中的待复核位置一次提交，由后台列出活动格以及每个选区涉及的行和列。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>提交两块复核范围</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="订单复核任务">订单复核任务</strong>中，从第一行数量拖至第二行金额，再按住
                    Ctrl（macOS 使用 ⌘）单击第三行备注“自提”。<br />结果：数量和金额组成四格选区，第三行备注单独成为新的活动格。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= btnReadSelection.ClientID %>'
                        title="后台读取复核任务">后台读取复核任务</strong>。<br />结果：<strong class="example-control-reference" data-example-control='<%= labResult.ClientID %>'
                        title="读取结果">读取结果</strong>显示活动格 <code>109 / Remark</code>。第 1 块列出行 <code>105、118</code> 和列 <code>Quantity、Amount</code>，第 2 块列出行
                    <code>109</code> 和列 <code>Remark</code>。后台按收到的顺序逐块读取行列标识。
                </li>
                <li>按住 Ctrl（macOS 使用 ⌘）再次单击第三行备注，再点<strong class="example-control-reference" data-example-control='<%= btnReadSelection.ClientID %>'
                        title="后台读取复核任务">后台读取复核任务</strong>。<br />结果：后台只收到第一块，活动格恢复为 <code>105 / Quantity</code>。</li>
            </ol>
            <p>也可以点击<strong>数量</strong>列头的空白处，再按住 Ctrl（macOS 使用 ⌘）点击<strong>仓库</strong>列头的空白处，提交后可读到两个各含八格的整列选区。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单复核任务">订单复核任务</strong>）：初始为 <code>Multiple</code>，允许追加或移除选区。</li>
                <li><code>SelectedCell</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单复核任务">订单复核任务</strong>）：回发时取得当前活动块的起选行和起选列。</li>
                <li><code>SelectedCellRanges</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="订单复核任务">订单复核任务</strong>）：回发时按选取顺序逐个读取矩形，每块保存行标识数组和列标识数组。</li>
            </ul>
        </section>
    </template>
</body>
</html>
