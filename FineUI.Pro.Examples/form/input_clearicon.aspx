<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="input_clearicon.aspx.cs" Inherits="FineUI.Pro.Examples.form.input_clearicon" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>输入框自动清空</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm runat="server" ID="SimpleForm1" IsFluid="true" BodyPadding="10" Title="输入框自动清空" ShowHeader="true">
            <Items>
                <f:TextBox runat="server" ID="tbxContact" Label="联系人" AutoShowClearIcon="true" Text="张三"></f:TextBox>
                <f:NumberBox runat="server" ID="nbxAmount" Label="金额" AutoShowClearIcon="true" Text="0"></f:NumberBox>
                <f:TextArea runat="server" ID="taNotes" Label="备注" AutoShowClearIcon="true"></f:TextArea>
                <f:DatePicker runat="server" ID="dpDelivery" Label="交付日期" AutoShowClearIcon="true"></f:DatePicker>
                <f:Button runat="server" ID="btnToggle" MarginRight="8" Text="切换清空图标" ClickHandler="onToggleClearClick"></f:Button>
                <f:Button runat="server" ID="btnSubmit" MarginRight="8" Text="提交" ClickHandler="onShowValuesClick"></f:Button>
                <f:Button runat="server" ID="btnReset" Text="还原初值" ClickHandler="onResetInputsClick"></f:Button>
            </Items>
        </f:SimpleForm>
    </form>
    <script>
        var tbxContactClientID = '<%= tbxContact.ClientID %>';
        var nbxAmountClientID = '<%= nbxAmount.ClientID %>';
        var taNotesClientID = '<%= taNotes.ClientID %>';
        var dpDeliveryClientID = '<%= dpDelivery.ClientID %>';

        let allowClear = true;

        function inputFields() {
            return [F(tbxContactClientID), F(nbxAmountClientID), F(taNotesClientID), F(dpDeliveryClientID)];
        }

        function onToggleClearClick(event) {
            allowClear = !allowClear;
            for (const field of inputFields()) {
                field.setClearIcon(allowClear);
            }
        }

        function onShowValuesClick(event) {
            const values = inputFields().map(field => field.getText() || '未填写');
            F.alert(F.htmlEncode(values.join(' / ')));
        }

        function onResetInputsClick(event) {
            resetInputs();
        }

        function resetInputs() {
            F(tbxContactClientID).setValue('张三');
            F(nbxAmountClientID).setValue(0);
            F(taNotesClientID).setValue('上午送达\n到货通知');
            F(dpDeliveryClientID).setValue('2026-12-08');
        }

        F.ready(resetInputs);

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在文本、数字、多行和日期输入框中分别清空当前内容。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>操作与结果</h3>
            <ol>
                <li>清空金额后点击<strong class="example-control-reference" data-example-control="<%= btnSubmit.ClientID %>"
                        title="提交">提交</strong>。<br />结果：金额显示为未填写，其他三项保持原值。</li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnReset.ClientID %>" title="还原初值">还原初值</strong>。<br />结果：金额恢复为
                    <code>0</code>，备注恢复两行。
                </li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnToggle.ClientID %>"
                        title="切换清空图标">切换清空图标</strong>。<br />结果：四个字段的内容不变，再点一次恢复。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>AutoShowClearIcon</code>（<strong class="example-control-reference" data-example-control="<%= tbxContact.ClientID %>"
                        title="联系人">联系人</strong>）：有内容时显示清空按钮，四个输入框初始均为 <code>true</code>。</li>
            </ul>
        </section>
    </template>
</body>
</html>
