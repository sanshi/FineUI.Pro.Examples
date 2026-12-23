<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="break_after.aspx.cs" Inherits="FineUI.Pro.Examples.autocolumn.break_after" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>主动换行</title>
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
                AutoColumnConfigMinColumnWidth="280" AutoColumnConfigMaxColumns="3" AutoColumnConfigSpace="20" runat="server">
                <Items>
                    <f:TextBox ID="tbxName" Label="姓名" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxEmail" Label="邮箱" AutoColumnBreakAfter="true" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxDepartment" Label="部门" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxPhone" Label="电话" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxCity" Label="城市" AutoColumnBreakAfter="true" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxAddress" Label="地址" AutoColumnSpan="2" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxPostalCode" Label="邮编" runat="server"></f:TextBox>
                </Items>
            </f:SimpleForm><output data-layout-result aria-live="polite"></output>
        </div>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/layout-preview.js") %>"></script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>演示在邮箱和城市之后主动结束当前行，不引入 FormRow。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-layout" aria-hidden="true"></i>调整预览与观察结果</h3>
            <p>在<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>'
                    title="客户资料">客户资料</strong>中操作：三列时姓名、邮箱排在第一行，部门从第二行开始；城市后地址从新行开始。<br />结果：两列时部门、电话排满第二行，城市单独一行后换行；一列时每项自然成行，不增加额外空白行。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>AutoColumnBreakAfter</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("tbxEmail").ClientID %>' title="邮箱">邮箱</strong>）：初始为
                    true，邮箱完成排列后结束当前行；城市同样设置为 true，隐藏项不执行换行。</li>
                <li><code>AutoColumnSpan</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("tbxAddress").ClientID %>' title="地址">地址</strong>）：初始为 2，与主动换行分别控制跨度和行边界。
                </li>
            </ul>
        </section>
    </template>
</body>
</html>
