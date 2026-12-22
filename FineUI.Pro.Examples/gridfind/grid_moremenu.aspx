<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_moremenu.aspx.cs" Inherits="FineUI.Pro.Examples.gridfind.grid_moremenu" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>更多菜单中的本页查找</title>
    <meta name="sourcefiles" content="~/res/js/grid.js" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" Title="学生资料" IsFluid="true" DataIDField="Id" EnableCheckBoxSelect="true" EnableColumnMove="true">
            <Columns>
                <f:RenderField ColumnID="Name" HeaderText="姓名" DataField="Name" />
                <f:RenderField ColumnID="Gender" HeaderText="性别" DataField="Gender" RendererFunction="renderGender" />
                <f:RenderField ColumnID="EntranceYear" HeaderText="入学年份" DataField="EntranceYear" />
                <f:RenderField ColumnID="Major" HeaderText="所学专业" DataField="Major" MinWidth="150px" ExpandUnusedSpace="true" />
                <f:RenderField ColumnID="Group" HeaderText="分组" DataField="Group" />
            </Columns>
            <Tools>
                <f:Tool ID="toolMore" IconFont="_More" ToolTip="更多操作" runat="server">
                    <Menu runat="server">
                        <f:MenuButton Text="在本页查找" IconFont="_TextSearch" ClickHandler="onFindClick" runat="server" />
                        <f:MenuButton Text="关闭查找" IconFont="_Close" ClickHandler="onCloseFindClick" runat="server" />
                    </Menu>
                </f:Tool>
            </Tools>
        </f:Grid>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <script>
        function onFindClick(event) {
            // 选中菜单项后菜单会收起，使用一直可见的更多操作按钮定位。
            F('<%= Grid1.ClientID %>').showFindBox(F('<%= toolMore.ClientID %>'));
        }

        function onCloseFindClick(event) {
            F('<%= Grid1.ClientID %>').hideFindBox();
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>从表格的更多操作菜单打开或关闭本页查找条，菜单收起后仍可继续查找。页面通过 <code>ClientModule.GridFind</code> 加载查找脚本。查找在浏览器中完成。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-text-search" aria-hidden="true"></i>通过菜单继续或结束查找</h3>
            <ol>
                <li>点击标题栏右侧的<strong class="example-control-reference" data-example-control="<%= toolMore.ClientID %>"
                        title="更多操作">更多操作</strong>，选择在本页查找。<br />结果：菜单收起后，查找条在三个点旁展开。</li>
                <li>输入 <code>化学</code>，按回车跳到董婷婷。再次从菜单选择在本页查找，输入框获得焦点，计数仍为 <code>2 / 3</code>。</li>
                <li>从同一菜单选择关闭查找，查找条收起，表格中的三处高亮同时消失。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>showFindBox()</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="学生资料">学生资料</strong>）：传入<strong class="example-control-reference" data-example-control="<%= toolMore.ClientID %>"
                        title="更多操作">更多操作</strong>，在始终可见的工具图标旁定位查找条，避免菜单收起后丢失位置。</li>
                <li><code>hideFindBox()</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="学生资料">学生资料</strong>）：关闭浮动查找条，同时清除本表格的查找词和高亮。</li>
            </ul>
        </section>
    </template>
</body>
</html>
