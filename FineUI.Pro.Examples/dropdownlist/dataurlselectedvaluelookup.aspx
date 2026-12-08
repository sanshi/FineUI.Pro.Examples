<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dataurlselectedvaluelookup.aspx.cs" Inherits="FineUI.Pro.Examples.dropdownlist.dataurlselectedvaluelookup" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>已选值回显</title>
    <meta name="sourcefiles" content="~/DropDownList/DataUrlData.ashx;~/DropDownList/DataUrlData.ashx.cs;~/Code/DataUrlCustomers.cs" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm ID="SimpleForm1" runat="server" IsFluid="true" Title="已选值回显" BodyPadding="10px" ShowHeader="true">
            <Items>
                <f:DropDownList ID="ddlCustomer" runat="server" Label="客户" DataUrl="~/DropDownList/DataUrlData.ashx" DataTextField="Name" DataValueField="Id"
                    DataEnableSelectField="Enabled" AutoSelectFirstItem="false" AutoShowClearIcon="true" EnableEdit="true" DatabasePaging="true" PageSize="50">
                </f:DropDownList>
                <f:Button ID="btnSelectPreset" runat="server" Text="改选客户308" OnClick="btnSelectPreset_Click"></f:Button>
            </Items>
        </f:SimpleForm>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>编辑页面只有选中编号时，按值补齐第一页之外的客户名称。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>已选值回显</h3>
            <ol>
                <li>打开页面，结果：<strong class="example-control-reference" data-example-control="<%= ddlCustomer.ClientID %>" title="客户">客户</strong>按
                    <code>C00105</code> 查询并显示 <code>上海客户00105</code>，无需先浏览候选第一页。
                </li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnSelectPreset.ClientID %>" title="改选客户308">改选客户308</strong>，结果：后台改为
                    <code>C00308</code>，浏览器显示 <code>深圳客户00308</code>。
                </li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-info" aria-hidden="true"></i>数据与操作范围</h3>
            <p>独立数据入口只返回模拟客户 JSON；控件事件使用本端业务回发。本页不执行数据库保存。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>SelectedValue</code>（<strong class="example-control-reference" data-example-control="<%= ddlCustomer.ClientID %>"
                        title="客户">客户</strong>）：初始为 <code>C00105</code>，名称通过同一地址的 <code>selectedValues</code> 查询补齐。</li>
                <li><code>DataUrl</code>（<strong class="example-control-reference" data-example-control="<%= ddlCustomer.ClientID %>"
                        title="客户">客户</strong>）：候选查询和按业务编号回显使用同一 JSON 地址。</li>
            </ul>
        </section>
    </template>
</body>
</html>
