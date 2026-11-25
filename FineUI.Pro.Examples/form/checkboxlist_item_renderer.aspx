<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="checkboxlist_item_renderer.aspx.cs"
    Inherits="FineUI.Pro.Examples.form.checkboxlist_item_renderer" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>复选框列表（自定义选项标签）</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm ID="SimpleForm1" IsFluid="true" MaxWidth="600" Title="复选框列表（自定义选项标签）" BodyPadding="10" runat="server">
            <Items>
                <f:CheckBoxList ID="cblPackages" Label="服务套餐" ColumnNumber="1" ItemRendererFunction="renderPackage" runat="server">
                    <f:CheckItem Text="云存储套餐" Value="storage" />
                    <f:CheckItem Text="备份套餐" Value="backup" />
                    <f:CheckItem Text="协作套餐" Value="team" Enabled="false" />
                </f:CheckBoxList>
            </Items>
        </f:SimpleForm>
        <br />
        <f:Button ID="btnReadSelection" Text="读取选中值" OnClick="btnReadSelection_Click" runat="server" />
        <br />
        <br />
        <f:Label ID="labResult" runat="server" />
    </form>
    <script>
        const packagePrices = {
            storage: '19 元/月',
            backup: '29 元/月',
            team: '39 元/月'
        };

        function renderPackage(item) {
            const name = F.htmlEncode(item.text);
            const detail = F.htmlEncode(packagePrices[item.value]);
            return '<strong>' + name + '</strong> · ' + detail;
        }
    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>复选框列表通过渲染函数在每个选项名称旁显示套餐价格。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-check" aria-hidden="true"></i>选择套餐并读取编码</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control="<%= cblPackages.ClientID %>" title="服务套餐">服务套餐</strong>中点击<strong>云存储套餐</strong>和<strong>备份套餐</strong>的文字，两项都被勾选，价格分别为<code>19 元/月</code>和<code>29 元/月</code>。禁用的<strong>协作套餐</strong>也显示价格，点击它无法勾选。</li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnReadSelection.ClientID %>" title="读取选中值">读取选中值</strong>。页面回发，后台读取选中值。<br />结果：显示<code>storage, backup</code>。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ItemRendererFunction</code>（<strong class="example-control-reference" data-example-control="<%= cblPackages.ClientID %>" title="服务套餐">服务套餐</strong>）：初始为<code>renderPackage</code>，将选项名称加粗并按选项值显示价格。</li>
            </ul>
        </section>
    </template>
</body>
</html>
