<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="responsive_to_container.aspx.cs" Inherits="FineUI.Pro.Examples.block.responsive_to_container" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>按容器宽度响应</title>
    <asp:PlaceHolder ID="HeadResources" runat="server">
        <link href="<%= PageContext.ResolveUrl("~/res/css/layout-preview.css") %>" rel="stylesheet" />
    </asp:PlaceHolder>
    <meta name="sourcefiles" content="~/res/css/layout-preview.css;~/res/js/layout-preview.js" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <div class="layout-preview" data-layout-preview
            data-layout-targets="<%= FineUI.Pro.ControlUtil.FindControl("PanelViewport").ClientID %> <%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>">
            <div class="layout-preview-tools">
                <button type="button" class="marginr" data-layout-width="1100">宽容器</button>
                <button type="button" class="marginr" data-layout-width="900">中容器</button>
                <button type="button" class="marginr" data-layout-width="600">窄容器</button>
                <button type="button" data-layout-width="fit">恢复自适应</button>
                <output data-layout-width-result aria-live="polite"></output>
            </div>
            <f:Panel ID="PanelViewport" Title="默认：按浏览器视口响应" Layout="Block" BlockConfigSpace="20" BodyPadding="10" IsFluid="true" runat="server">
                <Items>
                    <f:TextBox ID="tbxNameViewport" Label="姓名" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxEmailViewport" Label="邮箱" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxDepartmentViewport" Label="部门" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxPhoneViewport" Label="电话" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxCityViewport" Label="城市" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxAddressViewport" Label="地址" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                </Items>
            </f:Panel>
            <f:Panel ID="PanelPreview" Title="按容器正文宽度响应" Layout="Block" BlockConfigResponsiveTo="Container" BlockConfigSpace="20" BodyPadding="10"
                IsFluid="true" runat="server">
                <Items>
                    <f:TextBox ID="tbxName" Label="姓名" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxEmail" Label="邮箱" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxDepartment" Label="部门" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxPhone" Label="电话" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxCity" Label="城市" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                    <f:TextBox ID="tbxAddress" Label="地址" BlockSM="6" BlockMD="4" runat="server"></f:TextBox>
                </Items>
            </f:Panel><output data-layout-result aria-live="polite"></output>
        </div>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/layout-preview.js") %>"></script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>演示两个相同 Block 容器同步改宽，分别以视口和自身正文选择响应档位。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-layout" aria-hidden="true"></i>调整预览与观察结果</h3>
            <p>在<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>'
                    title="按容器响应预览">按容器响应预览</strong>中操作：保持宽屏浏览器不变，依次点击宽容器、中容器和窄容器。<br />结果：实际正文为 1100、900、600px
                时，下方容器依次三列、两列、一列；上方容器仍使用当前浏览器档位。可用空间不足时，目标宽度会限制在当前页面内，以实际正文宽度为准。输入值不因改宽而丢失。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>BlockConfigResponsiveTo</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("PanelPreview").ClientID %>' title="按容器响应预览">按容器响应预览</strong>）：初始为
                    <code>Container</code>，使用当前正文宽度；上方未设置，默认 <code>Viewport</code>。
                </li>
                <li><code>BlockSM</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("tbxName").ClientID %>' title="姓名">姓名</strong>）：初始为 6，小档位按 12 块中的 6 块排列。
                </li>
                <li><code>BlockMD</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("tbxName").ClientID %>' title="姓名">姓名</strong>）：初始为 4，中档位及以上按三列排列；每个子项仍按
                    Block 规则配置。</li>
            </ul>
        </section>
    </template>
</body>
</html>
