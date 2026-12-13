<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="trigger_click.aspx.cs" Inherits="FineUI.Pro.Examples.form.trigger_click" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>触发按钮点击事件</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm runat="server" ID="SimpleForm1" IsFluid="true" BodyPadding="10" Title="触发按钮点击事件" ShowHeader="true">
            <Items>
                <f:TextBox runat="server" ID="tbxBill" Label="申请单号" AutoShowClearIcon="true">
                    <Triggers>
                        <f:Trigger Name="Verify" IconFont="Check" ToolTip="校验单号" ClickHandler="onCheckBillClick" OnClick="tbxBill_Verify_Click"></f:Trigger>
                        <f:Trigger Name="Details" IconFont="List" ToolTip="查看明细" ClickHandler="onCheckBillClick" OnClick="tbxBill_Details_Click"></f:Trigger>
                    </Triggers>
                </f:TextBox>
                <f:Button runat="server" ID="btnSubmit" Text="提交" OnClick="btnSubmit_Click"></f:Button>
            </Items>
        </f:SimpleForm>
    </form>
    <script>
        function onCheckBillClick(event) {
            if (!this.getValue().trim()) {
                F.alert('请填写申请单号');
                return false;
            }
            return true;
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>先在浏览器检查申请单号，通过后按按钮名称处理费用申请。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>验证处理顺序</h3>
            <ol>
                <li>单号为空时点校验单号。<br />结果：页面提示请填写申请单号并停止处理。</li>
                <li>输入 <code>BX101</code>。<br />结果：依次点击校验单号和查看明细，分别显示校验通过和交通费 80 元。其他编号提示无权查看。每次点击只回发一次，后台仅允许读取示例单号 <code>BX101</code>。</li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnSubmit.ClientID %>" title="提交">提交</strong>再次读取单号。<br />结果：结果保留当前输入。
                </li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ClickHandler</code>（<strong class="example-control-reference" data-example-control="<%= tbxBill.ClientID %>"
                        title="申请单号">申请单号</strong>）：两个按钮都先调用 <code>onCheckBillClick</code>，返回 <code>false</code> 时停止本次操作。</li>
            </ul>
        </section>
    </template>
</body>
</html>
