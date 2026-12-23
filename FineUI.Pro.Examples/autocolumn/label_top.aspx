<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="label_top.aspx.cs" Inherits="FineUI.Pro.Examples.autocolumn.label_top" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>窄容器标签置顶</title>
    <asp:PlaceHolder ID="HeadResources" runat="server">
        <link href="<%= PageContext.ResolveUrl("~/res/css/layout-preview.css") %>" rel="stylesheet" />
    </asp:PlaceHolder>
    <meta name="sourcefiles" content="~/res/css/layout-preview.css;~/res/js/layout-preview.js" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <div class="layout-preview" data-layout-preview data-layout-targets="<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>">
            <div class="layout-preview-tools">
                <button type="button" class="marginr" data-layout-width="900">宽容器</button>
                <button type="button" class="marginr" data-layout-width="600">中容器</button>
                <button type="button" class="marginr" data-layout-width="350">窄容器</button>
                <button type="button" data-layout-width="fit">恢复自适应</button>
                <output data-layout-width-result aria-live="polite"></output>
            </div>
            <f:SimpleForm ID="PanelPreview" Title="客户资料" BodyPadding="10" Layout="AutoColumn" ShowHeader="true" ShowBorder="true" IsFluid="true"
                AutoColumnConfigMinColumnWidth="280" AutoColumnConfigMaxColumns="3" AutoColumnConfigSpace="20" ResponsiveLabelTopWidth="500" runat="server">
                <Items>
                    <f:TextBox ID="tbxName" Label="姓名" LabelAlign="Left" LabelWidth="100" Required="true" ShowRedStar="true" MessageTarget="Under"
                        HelperText="请填写联系人姓名。" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxPhone" Label="联系电话" LabelAlign="Right" LabelWidth="110" Required="true" MessageTarget="Under" HelperText="用于联系客户，请填写常用号码。"
                        runat="server"></f:TextBox>
                    <f:TextArea ID="txaNotes" Label="备注" LabelAlign="Right" AutoGrowHeight="true" AutoColumnSpanAll="true" Required="true" MessageTarget="Under"
                        HelperText="多行填写说明和下方错误可以同时保留。" runat="server"></f:TextArea>
                </Items>
            </f:SimpleForm>
            <div class="layout-preview-tools"><button type="button"
                    data-layout-validate="<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>">验证字段</button></div>
            <output data-layout-result aria-live="polite"></output>
        </div>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/layout-preview.js") %>"></script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>演示窄容器中将左右侧标签临时置顶，并在放宽后恢复每个字段原有的位置。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-layout" aria-hidden="true"></i>调整预览与观察结果</h3>
            <p>在<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>'
                    title="客户资料">客户资料</strong>中操作：保持字段为空，点击验证字段，再点击窄容器。<br />结果：正文小于 500px
                时标签位于输入框上方，填写说明和下方错误同时显示，下一行随实际高度下移。在备注输入多行文字后恢复宽度，姓名恢复左标签、联系电话和备注恢复右标签；节点与输入值保持。全部操作由浏览器完成。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ResponsiveLabelTopWidth</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>' title="客户资料">客户资料</strong>）：初始为
                    500，仅正文小于该像素阈值时将直接字段的侧标签置顶；恢复宽度或清除阈值后还原。</li>
                <li><code>LabelAlign</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("tbxPhone").ClientID %>' title="联系电话">联系电话</strong>）：初始为
                    <code>Right</code>；姓名初始为 <code>Left</code>，临时置顶不改写各自声明。
                </li>
                <li><code>HelperText</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("txaNotes").ClientID %>' title="备注">备注</strong>）：常驻填写说明，验证失败时继续与下方错误一起显示。
                </li>
                <li><code>AutoGrowHeight</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("txaNotes").ClientID %>' title="备注">备注</strong>）：初始为 true，标签、输入区和消息都计入布局高度。
                </li>
            </ul>
        </section>
    </template>
</body>
</html>
