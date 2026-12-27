<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_titletool.aspx.cs" Inherits="FineUI.Pro.Examples.gridfind.grid_titletool" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>标题栏中的本页查找</title>
    <meta name="sourcefiles" content="~/res/js/grid.js;~/Code/DataSourceUtil.cs" />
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
                <f:Tool ID="toolFind" IconFont="_TextSearch" ToolTip="在本页查找" ClickHandler="onFindClick" runat="server" />
            </Tools>
        </f:Grid>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <script>
        const Grid1ClientID = '<%= Grid1.ClientID %>';
        const toolFindClientID = '<%= toolFind.ClientID %>';

        function onFindClick(event) {
            F(Grid1ClientID).showFindBox(F(toolFindClientID));
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>使用表格标题栏的工具图标打开本页查找条，无需在工具栏预留输入框。页面通过 <code>ClientModule.GridFind</code> 加载查找脚本。查找在浏览器中完成。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-text-search" aria-hidden="true"></i>从标题栏查找专业名称</h3>
            <ol>
                <li>点击学生资料标题栏右侧的<strong class="example-control-reference" data-example-control="<%= toolFind.ClientID %>"
                        title="在本页查找">在本页查找</strong>图标。<br />结果：查找条在图标旁展开，光标进入输入框。</li>
                <li>输入 <code>化学</code>，表格标出三处匹配，计数显示 <code>1 / 3</code>。拖动左侧手柄，查找条会停在松开鼠标的位置。</li>
                <li>按 Esc 关闭查找条，三处高亮消失，焦点回到标题栏的查找图标。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>showFindBox()</code>（<strong class="example-control-reference" data-example-control="<%= Grid1.ClientID %>"
                        title="学生资料">学生资料</strong>）：传入<strong class="example-control-reference" data-example-control="<%= toolFind.ClientID %>"
                        title="在本页查找">在本页查找</strong>，在图标旁打开查找条。省略参数时在表格右上角打开。</li>
            </ul>
        </section>
    </template>
</body>
</html>
