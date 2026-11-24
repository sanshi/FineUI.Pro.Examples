<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="remote_with_cache.aspx.cs"
    Inherits="FineUI.Pro.Examples.dropdownlist.autocomplete.remote_with_cache" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
    <meta name="sourcefiles" content="~/dropdownlist/autocomplete/search.ashx" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm ID="SimpleForm1" IsFluid="true" runat="server" LabelWidth="60px" BodyPadding="10px" EnableCollapse="false" Title="简单表单">
            <Items>
                <f:DropDownList ID="ddlLanguage" runat="server" Label="编程语言" EnableEdit="true" ForceSelection="false" AutoSelectFirstItem="false"
                    DataUrl="~/dropdownlist/autocomplete/search.ashx" MinQueryLength="2" EnableQueryCache="true" EmptyText="输入字母 ja 或者 sc 试试，必须输入两个字符后才有自动提示">
                </f:DropDownList>
            </Items>
        </f:SimpleForm>

    </form>

    <template id="example-description">
        <section aria-label="页面描述">
            <p>输入至少两个字符查询服务器上的语言，同一搜索词可以复用已加载的候选。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>查询和复用候选</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control="<%= ddlLanguage.ClientID %>" title="编程语言">编程语言</strong>输入
                    <code>j</code>，页面提示继续输入；再输入 <code>ja</code>。<br />结果：服务器返回 Java 和 JavaScript。
                </li>
                <li>依次搜索 <code>sc</code>、<code>ja</code>，第二次出现的 ja 候选来自本页缓存。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>DataUrl</code>（<strong class="example-control-reference" data-example-control="<%= ddlLanguage.ClientID %>"
                        title="编程语言">编程语言</strong>）：指向语言查询接口，按当前输入返回匹配的候选。</li>
                <li><code>EnableQueryCache</code>（<strong class="example-control-reference" data-example-control="<%= ddlLanguage.ClientID %>"
                        title="编程语言">编程语言</strong>）：初始为 <code>true</code>，再次搜索相同文字时复用已成功加载的结果。</li>
                <li><code>ForceSelection</code>（<strong class="example-control-reference" data-example-control="<%= ddlLanguage.ClientID %>"
                        title="编程语言">编程语言</strong>）：初始为 <code>false</code>，允许保留列表外的文字。</li>
            </ul>
        </section>
    </template>
</body>
</html>
