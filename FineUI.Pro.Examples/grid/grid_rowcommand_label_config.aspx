<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_rowcommand_label_config.aspx.cs"
    Inherits="FineUI.Pro.Examples.grid.grid_rowcommand_label_config" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>设置命令文字</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="设置命令文字" ShowHeader="true" IsFluid="true" Height="230" DataIDField="Id" runat="server">
            <Listeners>
                <f:Listener Event="rowcommand" Handler="onGrid1RowCommand" />
            </Listeners>
            <Columns>
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="品名" Width="140" />
                <f:RenderField ColumnID="Code" DataField="Code" HeaderText="订单编号" Hidden="true" />
                <f:RenderField ColumnID="Actions" HeaderText="操作" Width="200">
                    <Commands>
                        <f:Command CommandName="show" Text="详情" ToolTip="查看订单" ConfiguratorFunction="configureOrder" />
                        <f:Command CommandName="inspect" IconFont="Eye" ToolTip="查看订单" ConfiguratorFunction="configureOrder" />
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

        function configureOrder(params, command) {
            const code = params.rowData.values.Code;
            if (command.text) {
                return {
                    text: code
                };
            }
            return {
                ariaLabel: command.tooltip + ' ' + code
            };
        }

        function onGrid1RowCommand(event, rowId) {
            F(labResultClientID).setText('查看订单 ' + rowId);
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>使用配置函数将每行订单编号显示为链接，同时让查看图标的读屏名称包含当前编号。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>核对编号与操作对象</h3>
            <ul>
                <li>点击<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>" title="设置命令文字">设置命令文字</strong>中的
                    <code>00151</code>。<br />结果：表格下方显示查看订单 00151。
                </li>
                <li>点击第二行的查看图标。<br />结果：下方改为查看订单 00152。两个入口均由浏览器处理。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ConfiguratorFunction</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="设置命令文字">设置命令文字</strong>的行命令）：返回 <code>text</code> 设置文字，返回 <code>ariaLabel</code>
                    设置图标的读屏名称。推荐按行返回显示配置，保留框架生成的命令链接。</li>
            </ul>
        </section>
    </template>
</body>
</html>
