<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="radiobuttonlist_item_renderer.aspx.cs"
    Inherits="FineUI.Pro.Examples.form.radiobuttonlist_item_renderer" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>单选框列表（自定义选项标签）</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm ID="SimpleForm1" IsFluid="true" MaxWidth="600" Title="单选框列表（自定义选项标签）" BodyPadding="10" runat="server">
            <Items>
                <f:RadioButtonList ID="rblDelivery" Label="配送方式" ColumnNumber="1" ItemRendererFunction="renderDelivery" runat="server">
                    <f:RadioItem Text="标准配送" Value="standard" />
                    <f:RadioItem Text="加急配送" Value="express" />
                    <f:RadioItem Text="到店自提" Value="pickup" Enabled="false" />
                </f:RadioButtonList>
            </Items>
        </f:SimpleForm>
        <br />
        <f:Button ID="btnReadSelection" Text="读取选中值" OnClick="btnReadSelection_Click" runat="server" />
        <br />
        <br />
        <f:Label ID="labResult" runat="server" />
    </form>
    <script>
        const deliveryTimes = {
            standard: '3 至 5 天送达',
            express: '次日送达',
            pickup: '当日可取'
        };

        function renderDelivery(item) {
            const name = F.htmlEncode(item.text);
            const detail = F.htmlEncode(deliveryTimes[item.value]);
            return '<strong>' + name + '</strong> · ' + detail;
        }
    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>单选框列表通过渲染函数在每个选项名称旁显示配送时效。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-check" aria-hidden="true"></i>切换配送方式并读取编码</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control="<%= rblDelivery.ClientID %>" title="配送方式">配送方式</strong>中点击<strong>标准配送</strong>，再点击<strong>加急配送</strong>。选中标记移到加急配送，标签显示<code>次日送达</code>。禁用的<strong>到店自提</strong>也显示时效，点击它无法切换选中项。</li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnReadSelection.ClientID %>" title="读取选中值">读取选中值</strong>。页面回发，后台读取选中值。<br />结果：显示<code>express</code>。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ItemRendererFunction</code>（<strong class="example-control-reference" data-example-control="<%= rblDelivery.ClientID %>" title="配送方式">配送方式</strong>）：初始为<code>renderDelivery</code>，将选项名称加粗并按选项值显示送达时间。</li>
            </ul>
        </section>
    </template>
</body>
</html>
