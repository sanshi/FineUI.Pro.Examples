<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_rowheadermenucopy.aspx.cs" Inherits="FineUI.Pro.Examples.gridrowheader.grid_rowheadermenucopy" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>右击行号复制整行</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="交接清单" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            EnableRowHeader="true" SelectCellsOnColumnHeaderClick="true" HighlightCellSelectionHeaders="true" EnableColumnLines="true" CellSelectionMode="Range" EnableCellCopy="true"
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
        <br />
        <div style="display:flex; flex-direction:column;">
            <f:TextArea ID="txaCopyResult" runat="server" Label="粘贴结果" LabelAlign="Top"
                Width="530px" Height="145px" CssStyle="max-width:100%;" />
        </div>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>从行号的右键菜单复制交接清单，既可以交接连续多笔订单，也可以只交接右击的那一笔。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>复制选中的连续订单</h3>
            <ol>
                <li>先勾选<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="交接清单">交接清单</strong>的第三笔订单待审核，再从行号 <code>1</code> 拖到 <code>2</code>。<br />结果：前两笔订单的十个业务格高亮，第三笔订单仍勾选。</li>
                <li>右击行号 <code>2</code>，选择<strong>复制（含表头）</strong>，然后在<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>按 Ctrl+V（macOS 使用 ⌘V）。<br />结果：第一行显示编号、数量、仓库、备注和状态，随后分别是订单 00105、00118 的明细。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-file" aria-hidden="true"></i>单独交接一笔订单</h3>
            <ol>
                <li>右击选区外的行号 <code>3</code>，选择<strong>复制选区</strong>，选中<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>中的旧内容并粘贴。<br />结果：文本框仅有第三笔订单的一行数据：00109、1、杭州仓、自提、待自提。</li>
                <li>在第一笔订单的编号至数量之间拖出两格，再右击行号 <code>1</code>。<br />结果：原两格扩展为这笔订单的全部五个业务格，可以从菜单复制完整的一笔。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableRowHeader</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="交接清单">交接清单</strong>）：初始为 <code>true</code>，从行号右击确定交接的整行范围。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="交接清单">交接清单</strong>）：初始为 <code>Range</code>，在已选的整行内右击保留多行，右击局部选区中的行号改为单行。</li>
                <li><code>EnableCellCopy</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="交接清单">交接清单</strong>）：初始为 <code>true</code>，行头菜单可复制选区或一并复制表头。</li>
            </ul>
        </section>
    </template>
</body>
</html>
