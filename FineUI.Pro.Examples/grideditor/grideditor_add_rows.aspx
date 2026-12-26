<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grideditor_add_rows.aspx.cs" Inherits="FineUI.Pro.Examples.grideditor.grideditor_add_rows" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>批量新增行</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="批量新增行" ShowHeader="true" IsFluid="true" Height="450" DataIDField="Id" EnableMultiSelect="false" AllowCellEditing="true"
            ClicksToEdit="1" TabEditableCell="true" runat="server">
            <Toolbars>
                <f:Toolbar ID="Toolbar1" runat="server">
                    <Items>
                        <f:Button ID="btnAddRows" Text="追加两行" ClickHandler="onAddRowsClick" runat="server" />
                    </Items>
                </f:Toolbar>
            </Toolbars>
            <Columns>
                <f:RowNumberField />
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
        const Grid1ClientID = '<%= Grid1.ClientID %>';

        function onAddRowsClick(event) {
            const grid = F(Grid1ClientID);
            // 一次追加整批明细，表尾顺序与数组一致。
            grid.addNewRecords([{
                    Name: '电机',
                    Quantity: 2
                },
                {
                    Name: '底座',
                    Quantity: 1
                }
            ], true);
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在普通表格中一次追加多行，按行号核对新增记录的顺序。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-plus" aria-hidden="true"></i>按顺序追加明细</h3>
            <p>点击<strong class="example-control-reference" data-example-control="<%= btnAddRows.ClientID %>" title="追加两行">追加两行</strong>。<br />结果：浏览器在第 4、5
                行依次新增电机和底座，数量分别为 <code>2</code> 和 <code>1</code>。再次点击，第 6、7 行按相同顺序追加。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>addNewRecords</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="批量新增行">批量新增行</strong>）：按电机、底座的顺序提供两条记录，第二个参数为 <code>true</code>，将整批记录追加到表尾。</li>
                <li><code>RowNumberField</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="批量新增行">批量新增行</strong>）：在首列显示从 <code>1</code> 开始的行号，新增后自动重新编号。</li>
            </ul>
        </section>
    </template>
</body>
</html>
