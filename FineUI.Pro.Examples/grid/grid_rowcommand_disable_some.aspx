<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_rowcommand_disable_some.aspx.cs" Inherits="FineUI.Pro.Examples.grid.grid_rowcommand_disable_some" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>按行禁用命令（渲染函数）</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" IsFluid="true" Title="按行禁用命令（渲染函数）" ShowBorder="true" ShowHeader="true" DataIDField="Id" DataKeyNames="Id,Name"
            OnRowCommand="Grid1_RowCommand">
            <Columns>
                <f:RowNumberField />
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="姓名" ExpandUnusedSpace="true" />
                <f:RenderField ColumnID="EntranceYear" DataField="EntranceYear" HeaderText="入学年份" />
                <f:RenderField ColumnID="Actions" Width="80px" TextAlign="Center" HeaderText="操作">
                    <Commands>
                        <f:Command CommandName="Action1" Icon="Pencil" RendererFunction="renderAction1Disabled" />
                        <f:Command CommandName="Action3" Icon="Delete" ConfirmText="你确定要这么做吗？" ConfirmTarget="Top" />
                    </Commands>
                </f:RenderField>
            </Columns>
        </f:Grid>
        <br /><br />
        <f:Label ID="labResult" EncodeText="false" runat="server" />
    </form>
    <script>
        function renderAction1Disabled(html, params) {
            if (Number(params.rowData.values.EntranceYear) === 2008) {
                const link = F.createElementFromHtml(html);
                link.classList.add('f-state-disabled');
                link.setAttribute('aria-disabled', 'true');
                link.setAttribute('data-qtip', '此行命令由 RendererFunction 禁用');
                return link;
            }
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>使用渲染函数按入学年份禁用编辑命令，保留同一行的删除入口。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>对照不同行的编辑命令</h3>
            <ul>
                <li>在<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>" title="按行禁用命令（渲染函数）">按行禁用命令（渲染函数）</strong>中找到入学年份为
                    <code>2008</code> 的记录。<br />结果：编辑图标呈禁用状态，点击不会触发回发。
                </li>
                <li>点击其他年份记录的编辑图标。<br />结果：后台收到该行的 <code>Action1</code> 命令，页面显示操作结果。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>RendererFunction</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="按行禁用命令（渲染函数）">按行禁用命令（渲染函数）</strong>的行命令）：为 2008 年入学的记录设置禁用样式和提示。此页演示修改默认链接，日常按行设置显示属性推荐使用同组的配置函数。</li>
            </ul>
        </section>
    </template>
</body>
</html>
