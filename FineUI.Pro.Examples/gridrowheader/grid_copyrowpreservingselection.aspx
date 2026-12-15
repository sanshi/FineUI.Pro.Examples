<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_copyrowpreservingselection.aspx.cs" Inherits="FineUI.Pro.Examples.gridrowheader.grid_copyrowpreservingselection" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>复制整行时保留行勾选（行选择）</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="待审订单" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id" EnableRowHeader="true"
            EnableColumnLines="true" EnableCellSelection="true" CellSelectionMode="Range" EnableCellCopy="true" EnableCheckBoxSelect="true"
            CheckBoxSelectOnly="true" EnableRowSelection="true" ShowSelectionMessage="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="150px" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" />
            </Columns>
        </f:Grid>
        <br />
        <div style="display:flex; flex-direction:column;">
            <f:TextArea ID="txaCopyResult" runat="server" Label="粘贴结果" LabelAlign="Top" Width="530px" Height="145px" CssStyle="max-width:100%;" />
        </div>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>用复选框勾选待审订单后，可以通过行号选中并复制另一行的全部数据，原有勾选保持不变。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>勾选第一行，复制第二行</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="待审订单">待审订单</strong>中单击第一行的复选框。<br />结果：订单
                    <code>00105</code> 被勾选。
                </li>
                <li>单击行号 <code>2</code>。<br />结果：第二行从编号到状态的五个单元格高亮，仍然只有第一行被勾选。</li>
                <li>右击第二行的仓库单元格，选择<strong>复制选区</strong>，再到<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>'
                        title="粘贴结果">粘贴结果</strong>按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：文本框中依次显示 <code>00118</code>、<code>3</code>、苏州仓、等待复核、待复核，仍然只有第一行被勾选。</li>
                <li>单击第三行的复选框。<br />结果：第一行和第三行同时被勾选，第二行的五个单元格仍在选区内。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableRowHeader</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="待审订单">待审订单</strong>）：初始为 <code>true</code>，行号位于复选框之前。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="待审订单">待审订单</strong>）：初始为 <code>Range</code>，单击行号只选中该行的业务单元格。</li>
                <li><code>EnableRowSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="待审订单">待审订单</strong>）：初始为 <code>true</code>，允许勾选待审订单。
                </li>
                <li><code>EnableCheckBoxSelect</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="待审订单">待审订单</strong>）：初始为 <code>true</code>，显示用于管理待审订单的复选框。</li>
                <li><code>CheckBoxSelectOnly</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="待审订单">待审订单</strong>）：初始为 <code>true</code>，只能通过复选框勾选或取消勾选订单。单击或右击普通单元格都不会改变行勾选状态。</li>
            </ul>
        </section>
    </template>
</body>
</html>
