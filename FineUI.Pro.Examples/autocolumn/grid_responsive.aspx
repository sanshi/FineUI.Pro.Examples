<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_responsive.aspx.cs" Inherits="FineUI.Pro.Examples.autocolumn.grid_responsive" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
    <meta name="sourcefiles"
        content="~/res/css/responsive-card.css;~/res/js/grid.js;~/res/js/responsive-card.js;~/res/css/layout-preview.css;~/res/js/layout-preview.js" />
    <%-- 将资源表达式放在独立容器内，保持 head 可追加控件，确保 FineUI 能插入公共脚本和样式。 --%>
    <asp:PlaceHolder runat="server">

        <link href="<%= PageContext.ResolveUrl("~/res/css/responsive-card.css") %>" rel="stylesheet" />
        <style>
        </style>
        <link href="<%= PageContext.ResolveUrl("~/res/css/layout-preview.css") %>" rel="stylesheet" />
    </asp:PlaceHolder>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <div class="layout-preview" data-layout-preview data-layout-targets="<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>">
            <div class="layout-preview-tools">
                <button type="button" class="marginr" data-layout-width="1200">宽容器</button>
                <button type="button" class="marginr" data-layout-width="1040">中容器</button>
                <button type="button" class="marginr" data-layout-width="900">窄容器</button>
                <button type="button" data-layout-width="fit">恢复自适应</button>
                <output data-layout-width-result aria-live="polite"></output>
            </div>
            <f:Panel ID="PanelPreview" IsFluid="true" ShowBorder="false" ShowHeader="false" Layout="AutoColumn" AutoColumnConfigMinColumnWidth="480"
                AutoColumnConfigMaxColumns="2" AutoColumnConfigSpace="20" runat="server">
                <Items>
                    <f:Grid Height="420" EnableCheckBoxSelect="true" KeepCurrentSelection="true" ID="Grid1" CssClass="responsive-card-grid" ShowBorder="true"
                        ShowHeader="true" Title="表格一" runat="server" EnableCollapse="false" DataIDField="Id"
                        DataAttributeFields="Name,Gender,Avatar,EntranceYear,Status,Desc" ResponsiveCardWidth="560" CardRendererFunction="renderResponsiveCard">
                        <Columns>
                            <f:RenderField ColumnID="UserProfile" Width="250" RendererFunction="renderUserProfile" HeaderText="基本信息"></f:RenderField>
                            <f:RenderCheckField ColumnID="AtSchool" DataField="AtSchool" RenderAsStaticField="true" HeaderText="是否在校" />
                            <f:RenderField Width="150px" ColumnID="Rate1" DataField="Rate1" FieldType="Int" HeaderText="评分" RendererFunction="renderRate1" />
                            <f:RenderField ColumnID="Major" DataField="Major" RendererFunction="renderMajor" ExpandUnusedSpace="true" MinWidth="150px"
                                HeaderText="所学专业" />
                            <f:RenderField ColumnID="Status" DataField="Status" RendererFunction="renderStatus" HeaderText="状态" />
                        </Columns>
                    </f:Grid>
                    <f:Grid Height="420" EnableCheckBoxSelect="true" KeepCurrentSelection="true" ID="Grid2" CssClass="responsive-card-grid" ShowBorder="true"
                        ShowHeader="true" Title="表格二" runat="server" EnableCollapse="false" DataIDField="Id"
                        DataAttributeFields="Name,Gender,Avatar,EntranceYear,Status,Desc" ResponsiveCardWidth="560" CardRendererFunction="renderResponsiveCard">
                        <Columns>
                            <f:RenderField ColumnID="UserProfile" Width="250" RendererFunction="renderUserProfile" HeaderText="基本信息"></f:RenderField>
                            <f:RenderCheckField ColumnID="AtSchool" DataField="AtSchool" RenderAsStaticField="true" HeaderText="是否在校" />
                            <f:RenderField Width="150px" ColumnID="Rate1" DataField="Rate1" FieldType="Int" HeaderText="评分" RendererFunction="renderRate1" />
                            <f:RenderField ColumnID="Major" DataField="Major" RendererFunction="renderMajor" ExpandUnusedSpace="true" MinWidth="150px"
                                HeaderText="所学专业" />
                            <f:RenderField ColumnID="Status" DataField="Status" RendererFunction="renderStatus" HeaderText="状态" />
                        </Columns>
                    </f:Grid>
                </Items>
            </f:Panel>
            <output data-layout-result aria-live="polite"></output>
        </div>
        <br />

    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <script src="<%= PageContext.ResolveUrl("~/res/js/responsive-card.js") %>"></script>
    <script src="<%= PageContext.ResolveUrl("~/res/js/layout-preview.js") %>"></script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>演示两个表格直接参加 AutoColumn 自动分列，并各自按实际分配宽度切换表格和卡片。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-layout" aria-hidden="true"></i>选择记录并调整容器</h3>
            <p>结果：在<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                    title="表格一">表格一</strong>选择一条记录，保持浏览器不变，点击宽容器、中容器、窄容器。外层正文为 1200px 时两列表格各约 590px，使用普通表格；1040px 时各约 510px，使用卡片；900px
                时外层转为一列，表格重新获得较大宽度并恢复普通表格。改宽和切换均由浏览器完成，原有数据、记录标识及选择保留；空间不足时按页面显示的实际宽度解释结果。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-info" aria-hidden="true"></i>兼容说明</h3>
            <p>旧属性 ResponsiveCardSize 已废弃，保留旧的视口断点行为。新代码使用像素阈值；显式清除新阈值会停用自动切换，不回退旧规则，也不立即改变当前显示模式。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ResponsiveCardWidth</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="表格一">表格一</strong>及表格二）：初始为
                    <code>560</code>，表格自身边框盒宽度小于阈值时显示卡片，等于阈值时显示普通表格。
                </li>
                <li><code>Layout</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>' title="布局预览">布局预览</strong>）：初始为
                    <code>AutoColumn</code>，最小列宽 480px，最多两列，间距 20px。
                </li>
                <li><code>CardRendererFunction</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="表格一">表格一</strong>）：初始为
                    <code>renderResponsiveCard</code>，沿用本页姓名、状态等卡片内容。
                </li>
            </ul>

        </section>
    </template>
</body>
</html>
