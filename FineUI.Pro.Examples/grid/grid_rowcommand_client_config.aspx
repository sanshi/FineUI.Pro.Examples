<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_rowcommand_client_config.aspx.cs"
    Inherits="FineUI.Pro.Examples.grid.grid_rowcommand_client_config" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>客户端行命令</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="客户端行命令" ShowHeader="true" IsFluid="true" Height="230" DataIDField="Id" runat="server">
            <Listeners>
                <f:Listener Event="rowcommand" Handler="onGrid1RowCommand" />
            </Listeners>
            <Columns>
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="品名" Width="140" />
                <f:RenderField ColumnID="Actions" HeaderText="操作" Width="200">
                    <Commands>
                        <f:Command CommandName="edit" IconFont="Edit" ToolTip="编辑" ConfiguratorFunction="configureEditAction" />
                    </Commands>
                </f:RenderField>
            </Columns>
        </f:Grid>
        <br />
        <div role="status" aria-live="polite">
            <f:Label ID="labResult" EncodeText="true" runat="server" />
        </div>
    </form>
    <script>
        const labResultClientID = '<%= labResult.ClientID %>';

        function configureEditAction(params) {
            return {
                tooltip: '编辑' + params.rowData.values.Name
            };
        }

        function onGrid1RowCommand(event, rowId) {
            F(labResultClientID).setText('编辑 ' + rowId);
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>用配置函数按品名设置编辑提示，点击时通过表格行命令事件读取当前行编号。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>执行本行操作</h3>
            <ul>
                <li>将鼠标移到<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="客户端行命令">客户端行命令</strong>第一行的编辑图标上。<br />结果：提示显示编辑密封圈。</li>
                <li>点击第二行的编辑图标。<br />结果：表格下方显示编辑 M02。此操作由浏览器完成。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ConfiguratorFunction</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="客户端行命令">客户端行命令</strong>的行命令）：只返回提示文字，在 <code>rowcommand</code> 中处理点击。推荐按行返回显示配置，保留框架生成的命令链接。</li>
            </ul>
        </section>
    </template>
</body>
</html>
