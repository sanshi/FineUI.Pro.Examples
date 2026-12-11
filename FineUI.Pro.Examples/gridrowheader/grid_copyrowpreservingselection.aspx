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
        <f:Grid ID="Grid1" runat="server" Title="待审订单" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            EnableRowHeader="true" EnableColumnLines="true" EnableCellSelection="true" CellSelectionMode="Range" EnableCellCopy="true" ClickOnContextMenu="false"
            EnableCheckBoxSelect="true" CheckBoxSelectOnly="false" EnableRowSelection="true"
            ShowSelectionMessage="true">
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
            <f:TextArea ID="txaCopyResult" runat="server" Label="粘贴结果" LabelAlign="Top"
                Width="530px" Height="145px" CssStyle="max-width:100%;" />
        </div>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>审核员保留已勾选的待审订单，同时从另一笔订单摘取完整交接明细。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>保留待审记录，交接另一笔订单</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="待审订单">待审订单</strong>中单击第一行编号 <code>00105</code>。<br />结果：第一笔订单的复选框被勾选。</li>
                <li>单击第二行左侧的行号 <code>2</code>。<br />结果：第二笔订单的五个业务格形成选区，第一行复选框继续勾选，第二行复选框仍为空。</li>
                <li>右击第二行的仓库单元格，选择<strong>复制选区</strong>，再到<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：粘出第二笔订单的编号 00118、数量 3、仓库“苏州仓”和备注“等待复核”。第一行继续勾选，第二行仍未勾选。</li>
                <li>单击第三笔订单的复选框。<br />结果：第一、第三笔订单同时勾选，审核清单由复选框继续管理。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableRowHeader</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="待审订单">待审订单</strong>）：初始为 <code>true</code>，行号位于复选框之前。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="待审订单">待审订单</strong>）：初始为 <code>Range</code>，行号单击只选中本行的业务格。</li>
                <li><code>EnableRowSelection</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="待审订单">待审订单</strong>）：初始为 <code>true</code>，
                    也是默认值，允许勾选待审订单。
                </li>
                <li><code>EnableCheckBoxSelect</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="待审订单">待审订单</strong>）：初始为 <code>true</code>，显示用于管理待审订单的复选框。</li>
                <li><code>CheckBoxSelectOnly</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="待审订单">待审订单</strong>）：初始为 <code>false</code>，普通业务格单击也能选中记录。</li>
                <li><code>ClickOnContextMenu</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="待审订单">待审订单</strong>）：初始为 <code>false</code>。
                    右击业务格时跳过行点击处理。复制第二笔订单时，第一笔继续勾选，审核清单不会因为这次右击而改变。
                </li>
            </ul>
        </section>
    </template>
</body>
</html>
