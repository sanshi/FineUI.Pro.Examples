<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="gridtree_rowcommand_hover.aspx.cs"
    Inherits="FineUI.Pro.Examples.gridtree.gridtree_rowcommand_hover" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>树表格悬停命令</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="树表格悬停命令" ShowHeader="true" IsFluid="true" Height="460" DataIDField="Id" EnableMultiSelect="false" AllowCellEditing="true"
            ClicksToEdit="1" EnableTree="true" TreeColumn="Name" DataParentIDField="ParentId" AllowColumnLocking="true" OnRowDataBound="Grid1_RowDataBound"
            runat="server">
            <Listeners>
                <f:Listener Event="rowcommand" Handler="onGrid1RowCommand" />
            </Listeners>
            <Columns>
                <f:RenderField ColumnID="Sequence" DataField="Sequence" HeaderText="层级号" Width="108" />
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="品名" Width="365" EnableLock="true" Locked="true" CommandDisplayType="Hover">
                    <Editor>
                        <f:TextBox ID="tbxName" Required="true" runat="server" />
                    </Editor>
                    <Commands>
                        <f:Command CommandName="details" IconFont="Eye" ToolTip="查看详情" />
                        <f:Command CommandName="addRemark" IconFont="Edit" ToolTip="添加备注" />
                    </Commands>
                </f:RenderField>
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="品号" Width="190" />
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="数量" Width="106" />
                <f:RenderField ColumnID="Remark" DataField="Remark" HeaderText="备注" Width="620" />
            </Columns>
        </f:Grid>
        <br />
        <div role="status" aria-live="polite">
            <f:Label ID="labResult" EncodeText="true" runat="server" />
        </div>
    </form>
    <script>
        const labResultClientID = '<%= labResult.ClientID %>';

        function onGrid1RowCommand(event, rowId, rowIndex, columnId, commandName) {
            const grid = this;
            const row = grid.getRowData(rowId).values;
            const result = F(labResultClientID);
            if (commandName === 'details') {
                result.setText(rowId + ' · ' + row.Name);
            }
            if (commandName === 'addRemark') {
                F.prompt({
                    message: '请输入备注',
                    messageKind: 'question',
                    defaultValue: row.Remark,
                    ok: function(value) {
                        grid.updateCellValue(rowId, {
                            Remark: value
                        });
                        result.setText(rowId + ' · ' + value);
                    }
                });
            }
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在树表格的品名列悬停时显示查看详情和添加备注。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>区分展开与操作</h3>
            <ul>
                <li>展开或收起 A2 只改变配件的可见性。点击 A2-03 的查看详情<br />结果：再点击另一分支同品号的详情，核对下方不同的行编号。</li>
                <li>通过表头菜单锁定或解锁品名列<br />结果：再横向滚动。添加备注只更新目标行，点击品名正文仍可编辑。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>TreeColumn</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="树表格悬停命令">树表格悬停命令</strong>）：初始为 <code>Name</code>，品名列同时显示层级、正文和悬停命令。</li>
            </ul>
        </section>
    </template>
</body>
</html>
