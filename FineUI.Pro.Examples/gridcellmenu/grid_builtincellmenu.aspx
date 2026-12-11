<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_builtincellmenu.aspx.cs" Inherits="FineUI.Pro.Examples.gridcellmenu.grid_builtincellmenu" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridcellmenu/CellMenuOrders.cs" />
    <title>内置单元格右键菜单</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="启用右键菜单的订单" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            EnableCellSelection="true" CellSelectionMode="Single" EnableRowSelection="false" EnableCellCopy="true">
            <Columns>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="编号" Width="105px" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="85px" FieldType="Int" />
                <f:RenderField ColumnID="Warehouse" DataField="Warehouse" HeaderText="仓库" Width="130px" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="150px" />
                <f:RenderField ColumnID="Status" DataField="Status" HeaderText="状态" Width="120px" />
            </Columns>
        </f:Grid>
        <br />
        <f:Grid ID="Grid2" runat="server" Title="关闭右键菜单的订单" IsFluid="true" ShowHeader="true" ShowBorder="true" DataIDField="Id"
            EnableCellSelection="true" CellSelectionMode="Single" EnableRowSelection="false" ShowCellContextMenu="false"
            EnableCellCopy="true">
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
            <p>对照两张可复制的订单表，查看开启和关闭正文右键菜单时的操作。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>从菜单或键盘复制编号</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="启用右键菜单的订单">启用右键菜单的订单</strong>的第一行编号上右击，选择<strong>复制单元格</strong>。<br />结果：点击<strong class="example-control-reference" data-example-control='<%= txaCopyResult.ClientID %>' title="粘贴结果">粘贴结果</strong>并按 Ctrl+V（macOS 使用 ⌘V），可读到 <code>00105</code>。</li>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid2.ClientID %>' title="关闭右键菜单的订单">关闭右键菜单的订单</strong>中右击编号 <code>00118</code>。<br />结果：显示浏览器原有菜单。按 Esc 关闭后，单击编号并按 Ctrl+C（macOS 使用 ⌘C），选中结果框的原有文字并粘贴，内容变为 <code>00118</code>。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ShowCellContextMenu</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="启用右键菜单的订单">启用右键菜单的订单</strong>、<strong class="example-control-reference" data-example-control='<%= Grid2.ClientID %>' title="关闭右键菜单的订单">关闭右键菜单的订单</strong>）：第一张表沿用默认值 <code>true</code>，第二张初始为 <code>false</code>，保留浏览器菜单。</li>
                <li><code>EnableCellCopy</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="启用右键菜单的订单">启用右键菜单的订单</strong>、<strong class="example-control-reference" data-example-control='<%= Grid2.ClientID %>' title="关闭右键菜单的订单">关闭右键菜单的订单</strong>）：初始均为 <code>true</code>，单格复制可使用系统剪贴板。</li>
            </ul>
        </section>
    </template>
</body>
</html>
