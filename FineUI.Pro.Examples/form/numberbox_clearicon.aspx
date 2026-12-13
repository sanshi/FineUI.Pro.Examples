<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="numberbox_clearicon.aspx.cs" Inherits="FineUI.Pro.Examples.form.numberbox_clearicon" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>数字输入框清空与步进</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm runat="server" ID="SimpleForm1" IsFluid="true" BodyPadding="10" Title="数字输入框清空与步进" ShowHeader="true">
            <Items>
                <f:NumberBox runat="server" ID="nbxPrice" Label="单价" AutoShowClearIcon="true" Text="12" TriggerType="Stack"></f:NumberBox>
                <f:NumberBox runat="server" ID="nbxDiscount" Label="折扣" AutoShowClearIcon="true" Text="0" TriggerType="Tile"></f:NumberBox>
                <f:NumberBox runat="server" ID="nbxCount" Label="件数" AutoShowClearIcon="true" Text="3" TriggerType="Separate"></f:NumberBox>
                <f:Button runat="server" ID="btnSpin" MarginRight="8" Text="切换步进" ClickHandler="onToggleSpinClick"></f:Button>
                <f:Button runat="server" ID="btnClear" MarginRight="8" Text="切换清空图标" ClickHandler="onToggleClearClick"></f:Button>
                <f:Button runat="server" ID="btnTotal" Text="查看汇总" ClickHandler="onShowQuoteClick"></f:Button>
            </Items>
        </f:SimpleForm>
    </form>
    <script>
        var nbxPriceClientID = '<%= nbxPrice.ClientID %>';
        var nbxDiscountClientID = '<%= nbxDiscount.ClientID %>';
        var nbxCountClientID = '<%= nbxCount.ClientID %>';

        let allowSpin = true;
        let allowClear = true;

        function quoteFields() {
            return [F(nbxPriceClientID), F(nbxDiscountClientID), F(nbxCountClientID)];
        }

        function onToggleSpinClick(event) {
            allowSpin = !allowSpin;
            for (const field of quoteFields()) {
                field.setTriggerVisible(1, allowSpin);
                field.setTriggerVisible(2, allowSpin);
            }
        }

        function onToggleClearClick(event) {
            allowClear = !allowClear;
            for (const field of quoteFields()) {
                field.setClearIcon(allowClear);
            }
        }

        function onShowQuoteClick(event) {
            const values = quoteFields().map(field => field.getText() || '未填写');
            F.alert(F.htmlEncode('单价、折扣、件数依次为 ' + values.join(' / ')));
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>单独控制三种数字框布局中的步进和清空。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>操作与结果</h3>
            <ol>
                <li>单价初始为 <code>12</code>。<br />结果：点击向下箭头变为 <code>11</code>，再点清空后单价留空。</li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnSpin.ClientID %>" title="切换步进">切换步进</strong>。<br />结果：箭头隐藏。折扣为
                    <code>0</code> 时依然可以清空。
                </li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnTotal.ClientID %>"
                        title="查看汇总">查看汇总</strong>。<br />结果：空值显示未填写，已填的零保留。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>TriggerType</code>（<strong class="example-control-reference" data-example-control="<%= nbxPrice.ClientID %>"
                        title="单价">单价</strong>）：单价、折扣、件数依次为 <code>Stack</code>、<code>Tile</code>、<code>Separate</code>。</li>
            </ul>
        </section>
    </template>
</body>
</html>
