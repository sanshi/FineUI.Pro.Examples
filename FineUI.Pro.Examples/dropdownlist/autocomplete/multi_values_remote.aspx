<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="multi_values_remote.aspx.cs"
    Inherits="FineUI.Pro.Examples.dropdownlist.autocomplete.multi_values_remote" %>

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
                    EnableMultiSelect="true" MultiSelectMode="Tags" DataUrl="~/dropdownlist/autocomplete/search.ashx" MinQueryLength="1"
                    EmptyText="输入字母 a 试试，可以输入多个值">
                </f:DropDownList>
            </Items>
        </f:SimpleForm>

    </form>

    <template id="example-description">
        <section aria-label="页面描述">
            <p>从服务器搜索语言，用标签保存多次搜索的结果和手写文字。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>输入并选择语言</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control="<%= ddlLanguage.ClientID %>" title="编程语言">编程语言</strong>输入 <code>act</code>
                    并选择 <code>ActionScript</code>。<br />结果：出现第一个标签。</li>
                <li>输入 <code>py</code> 并选择 <code>Python</code>，两个标签同时保留。</li>
                <li>填写 <code>自定义语言</code> 并离开输入框，文字成为独立标签；关闭任一标签只移除该项。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>MultiSelectMode</code>（<strong class="example-control-reference" data-example-control="<%= ddlLanguage.ClientID %>"
                        title="编程语言">编程语言</strong>）：初始为 <code>Tags</code>，每个已选值显示为可移除的标签。</li>
                <li><code>DataUrl</code>（<strong class="example-control-reference" data-example-control="<%= ddlLanguage.ClientID %>"
                        title="编程语言">编程语言</strong>）：指向语言查询接口，按当前输入返回匹配的候选。</li>
                <li><code>ForceSelection</code>（<strong class="example-control-reference" data-example-control="<%= ddlLanguage.ClientID %>"
                        title="编程语言">编程语言</strong>）：初始为 <code>false</code>，允许保留列表外的文字。</li>
            </ul>
        </section>
    </template>
</body>
</html>
