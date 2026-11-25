<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="datalist_image_text.aspx.cs" Inherits="FineUI.Pro.Examples.datalist.datalist_image_text" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>图文列表</title>
    <style>
        .country-summary {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            white-space: normal;
        }
        .country-summary img {
            margin-top: 3px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Panel ID="PanelCountries" runat="server" Title="国家列表" IsFluid="true" MaxWidth="700" BodyPadding="10">
            <Items>
                <f:DataList ID="DataListCountries" runat="server" />
            </Items>
        </f:Panel>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>用同一条列表项展示国旗、国家名称和简介，同时保留国家编码和纯文字名称。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-list" aria-hidden="true"></i>查看图文列表项</h3>
            <p>在<strong class="example-control-reference" data-example-control="<%= DataListCountries.ClientID %>" title="国家列表">国家列表</strong>中找到法国。<br />结果：国旗位于左侧，右侧第一行是加粗的法国，下面是法国简介。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>Display</code>（<strong class="example-control-reference" data-example-control="<%= DataListCountries.ClientID %>" title="国家列表">国家列表</strong>的列表项）：将图片、名称和简介组合为 HTML，国家名称仍可作为纯文字读取。</li>
            </ul>
        </section>
    </template>
</body>
</html>
