<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_rowcommand_client_renderer.aspx.cs"
    Inherits="FineUI.Pro.Examples.grid.grid_rowcommand_client_renderer" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>接管链接点击</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="接管链接点击" ShowHeader="true" IsFluid="true" Height="230" DataIDField="Id" runat="server">
            <Columns>
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="品名" Width="140" />
                <f:RenderField ColumnID="Actions" HeaderText="操作" Width="200">
                    <Commands>
                        <f:Command CommandName="edit" IconFont="Edit" ToolTip="编辑" RendererFunction="renderEditAction" />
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

        function renderEditAction(html, params) {
            const link = F.createElementFromHtml(html);
            // 页面单独处理这个链接的点击，移除框架的命令标记，避免同时触发行命令。
            link.classList.remove('f-grid-command');
            link.classList.add('edit-product');
            link.dataset.rowId = params.rowId;
            link.setAttribute('data-qtip', '编辑' + params.rowData.values.Name);
            return link;
        }

        F.ready(function() {
            const grid = document.getElementById('<%= Grid1.ClientID %>');
            grid.addEventListener('click', function(event) {
                const link = event.target.closest('a.edit-product');
                if (link) {
                    event.preventDefault();
                    F(labResultClientID).setText('编辑 ' + link.dataset.rowId);
                }
            });
        });

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>用渲染函数按品名设置编辑提示，点击时由页面自己的点击处理函数读取当前行编号。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>执行本行操作</h3>
            <ul>
                <li>将鼠标移到<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="接管链接点击">接管链接点击</strong>第一行的编辑图标上。<br />结果：提示显示编辑密封圈。</li>
                <li>点击第二行的编辑图标。<br />结果：表格下方显示编辑 M02。此操作由浏览器完成。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>RendererFunction</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="接管链接点击">接管链接点击</strong>的行命令）：移除框架的命令标记，改由页面处理点击。需要保留表格的行命令事件时，参看上一级的“客户端行命令”示例。</li>
            </ul>
        </section>
    </template>
</body>
</html>
