<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grideditor_add_at_index.aspx.cs" Inherits="FineUI.Pro.Examples.grideditor.grideditor_add_at_index" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>指定位置新增行</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="指定位置新增行" ShowHeader="true" IsFluid="true" Height="350" DataIDField="Id" EnableMultiSelect="false" AllowCellEditing="true"
            ClicksToEdit="1" TabEditableCell="true" runat="server">
            <Toolbars>
                <f:Toolbar ID="Toolbar1" runat="server">
                    <Items>
                        <f:Button ID="btnAddAtIndex" Text="在第 2 行新增" ClickHandler="onAddAtIndexClick" runat="server" />
                    </Items>
                </f:Toolbar>
            </Toolbars>
            <Columns>
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="品名" ExpandUnusedSpace="true" MinWidth="230">
                    <Editor>
                        <f:TextBox ID="tbxName" Required="true" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="110">
                    <Editor>
                        <f:NumberBox ID="nbxQuantity" Required="true" MinValue="1" NoDecimal="true" runat="server" />
                    </Editor>
                </f:RenderField>
            </Columns>
        </f:Grid>
    </form>
    <script>
        function onAddAtIndexClick(event) {
            const grid = F('<%= Grid1.ClientID %>');
            // 位置从 0 开始，传 1 把电机放在第二行，重绘后直接编辑数量。
            grid.addNewRecord({
                Name: '电机',
                Quantity: 1
            }, 1, 'Quantity');
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在普通表格的指定位置新增一行，并直接编辑新行的数量。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-plus" aria-hidden="true"></i>在两行之间新增</h3>
            <ol>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnAddAtIndex.ClientID %>" title="在第 2 行新增">在第 2
                        行新增</strong>。<br />结果：浏览器在控制柜与变频器之间新增电机，数量格自动进入编辑状态。</li>
                <li>输入 <code>3</code> 并按回车。<br />结果：电机的数量变为 <code>3</code>，原来的变频器排在第三行。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>addNewRecord</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="指定位置新增行">指定位置新增行</strong>）：第二个参数为 <code>1</code>，表示从零开始计数的第二行。第三个参数为 <code>Quantity</code>，指定新增后编辑数量列。</li>
            </ul>
        </section>
    </template>
</body>
</html>
