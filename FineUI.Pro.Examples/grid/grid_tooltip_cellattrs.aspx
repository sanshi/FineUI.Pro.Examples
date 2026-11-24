<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_tooltip_cellattrs.aspx.cs" Inherits="FineUI.Pro.Examples.grid.grid_tooltip_cellattrs" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>


</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" ShowBorder="true" ShowHeader="true" Title="表格" runat="server" EnableCollapse="false">
            <Columns>
                <f:RowNumberField />
                <f:RenderField DataField="Name" HeaderText="姓名" />
                <f:RenderField ColumnID="Gender" HeaderText="性别" DataField="Gender" RendererFunction="renderGender" />
                <f:RenderField DataField="EntranceYear" HeaderText="入学年份" />
                <f:RenderField DataField="AtSchool" HeaderText="是否在校" RendererFunction="renderInverseCheck1" />
                <f:RenderField HeaderText="所学专业" DataField="Major" Width="150px" RendererFunction="renderTooltip2" />
                <f:RenderField HeaderText="所学专业" DataField="Major" RendererFunction="renderMajor" Width="150px" />
                <f:RenderField HeaderText="所学专业" DataField="Major" RendererFunction="renderMajorLink" ExpandUnusedSpace="true" MinWidth="150px" />
            </Columns>
        </f:Grid>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <script>
        function renderInverseCheck1(value, params) {
            var checked = String(value).toLowerCase() === 'false';
            const icon = document.createElement('i');
            icon.className = 'f-icon f-iconfont f-grid-static-checkbox';
            icon.classList.toggle('f-checked', checked);
            return icon;
        }

        function renderTooltip2(value, params) {
            const label = document.createElement('span');
            label.textContent = value;
            label.setAttribute('data-qtip', F.htmlEncode(value));
            return label;
        }

    </script>
    <script>
        function renderMajor(value, params) {
            params.cellAttrs = {
                'data-qtip': F.htmlEncode(value)
            };
            return value;
        }

        function renderMajorLink(value, params) {
            var encodedValue = F.htmlEncode(value);
            params.cellAttrs = {
                'data-qtip': encodedValue
            };
            //var url = 'http://gsa.ustc.edu.cn/search?q=' + F.urlEncode(value);
            //return F.formatString('<a href="{0}" target="_blank">{1}</a>', url, F.htmlEncode(value));
            const link = document.createElement('a');
            link.target = '_blank';
            link.href = 'http://gsa.ustc.edu.cn/search?q=' + F.urlEncode(value);
            link.textContent = value;
            return link;
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在渲染函数中给单元格本身设置提示属性，扩大提示触发范围。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>悬停查看单元格提示</h3>
            <ul>
                <li>把鼠标移到<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>的专业等提示单元格的文字与空白边缘。<br />结果：整个单元格都可触发提示，因为 data-qtip 写在单元格属性中，而不是只写在内部文字或链接上。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>params.cellAttrs / data-qtip</code>（<strong>列渲染函数</strong>，位于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="表格">表格</strong>）：渲染时把提示属性写入当前单元格，空白部分也在触发范围内。
                </li>
            </ul>
        </section>
    </template>
</body>
</html>
