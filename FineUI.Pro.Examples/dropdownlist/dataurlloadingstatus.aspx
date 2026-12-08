<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dataurlloadingstatus.aspx.cs" Inherits="FineUI.Pro.Examples.dropdownlist.dataurlloadingstatus" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>远程加载状态</title>
    <meta name="sourcefiles" content="~/DropDownList/DataUrlData.ashx;~/DropDownList/DataUrlData.ashx.cs;~/Code/DataUrlCustomers.cs" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm ID="SimpleForm1" runat="server" IsFluid="true" Title="加载状态与失败重试" BodyPadding="10px" ShowHeader="true">
            <Items>
                <f:DropDownList ID="ddlCustomer" runat="server" Label="客户" DataUrl="~/DropDownList/DataUrlData.ashx" DataTextField="Name" DataValueField="Id"
                    DataEnableSelectField="Enabled" AutoSelectFirstItem="false" AutoShowClearIcon="true" EnableEdit="true" DatabasePaging="true" PageSize="50"
                    MessageTarget="Under"></f:DropDownList>
                <f:Button ID="btnSlow" runat="server" Text="模拟慢响应" CssClass="marginr" OnClick="btnSlow_Click"></f:Button>
                <f:Button ID="btnEmpty" runat="server" Text="模拟没有结果" CssClass="marginr" OnClick="btnEmpty_Click"></f:Button>
                <f:Button ID="btnFailure" runat="server" Text="模拟首次失败" CssClass="marginr" OnClick="btnFailure_Click"></f:Button>
                <f:Button ID="btnInvalidSelection" runat="server" Text="模拟编号失效" OnClick="btnInvalidSelection_Click"></f:Button>
            </Items>
        </f:SimpleForm>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>通过固定的演示场景观察加载中、无结果、失败重试及编号失效的提示。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>加载状态与失败重试</h3>
            <ol>
                <li>先点击<strong class="example-control-reference" data-example-control="<%= btnSlow.ClientID %>" title="模拟慢响应">模拟慢响应</strong>再展开<strong
                        class="example-control-reference" data-example-control="<%= ddlCustomer.ClientID %>" title="客户">客户</strong>，结果：先显示加载提示，约 800ms 后出现候选。
                </li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnEmpty.ClientID %>"
                        title="模拟没有结果">模拟没有结果</strong>后展开，结果：显示没有匹配选项的提示，不生成空值占位项。</li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnFailure.ClientID %>"
                        title="模拟首次失败">模拟首次失败</strong>后展开，结果：本次演示第一次查询失败并显示<strong>重试</strong>；点击重试，使用同一数据地址成功加载客户。</li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnInvalidSelection.ClientID %>" title="模拟编号失效">模拟编号失效</strong>，结果：按
                    <code>C99999</code> 回显时找不到记录，字段下方显示当前选择不可用的提示，需要重新选择。
                </li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-info" aria-hidden="true"></i>数据与操作范围</h3>
            <p>独立数据入口只返回模拟客户 JSON；控件事件使用本端业务回发。本页不执行数据库保存。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>DataUrl</code>（<strong class="example-control-reference" data-example-control="<%= ddlCustomer.ClientID %>"
                        title="客户">客户</strong>）：演示按钮切换固定状态参数，不改变产品的请求协议；每次模拟失败使用独立演示编号。</li>
                <li><code>MessageTarget</code>（<strong class="example-control-reference" data-example-control="<%= ddlCustomer.ClientID %>"
                        title="客户">客户</strong>）：初始为 <code>Under</code>，把编号失效的校验提示显示在客户字段下方。</li>
            </ul>
        </section>
    </template>
</body>
</html>
