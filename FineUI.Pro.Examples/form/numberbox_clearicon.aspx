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
                <f:NumberBox runat="server" ID="nbxPrice" Label="单价" AutoShowClearIcon="true" Text="12" TriggerType="Stack" />
                <f:NumberBox runat="server" ID="nbxDiscount" Label="折扣" AutoShowClearIcon="true" Text="0" TriggerType="Tile" />
                <f:NumberBox runat="server" ID="nbxCount" Label="件数" AutoShowClearIcon="true" Text="3" TriggerType="Separate" />
            </Items>
        </f:SimpleForm>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在三种步进布局下，数字输入框都可以单独清空数值，保留增减按钮。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-sort" aria-hidden="true"></i>增减和清空数值</h3>
            <ul>
                <li>
                    点击<strong class="example-control-reference" data-example-control="<%= nbxPrice.ClientID %>" title="单价">单价</strong>的向下箭头，再点击清空图标。<br />
                    结果：单价从<code>12</code>减到<code>11</code>，随后留空，增减按钮仍然可见。
                </li>
                <li>
                    点击<strong class="example-control-reference" data-example-control="<%= nbxDiscount.ClientID %>" title="折扣">折扣</strong>的清空图标。<br />
                    结果：初始值<code>0</code>被清空，平铺的两个箭头仍然可见。
                </li>
                <li>
                    点击<strong class="example-control-reference"
                        data-example-control="<%= nbxCount.ClientID %>" title="件数">件数</strong>右侧的向上箭头，再点左侧的向下箭头。<br />
                    结果：件数从<code>3</code>增加到<code>4</code>，再回到<code>3</code>，清空图标始终可用。
                </li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li>
                    <code>AutoShowClearIcon</code>（<strong class="example-control-reference"
                        data-example-control="<%= nbxPrice.ClientID %>" title="单价">单价</strong>、折扣和件数）：
                    初始均为<code>true</code>，有值时在步进按钮之外显示清空图标。
                </li>
                <li>
                    <code>TriggerType</code>（<strong class="example-control-reference"
                        data-example-control="<%= nbxPrice.ClientID %>" title="单价">单价</strong>、折扣和件数）：
                    三个数字框依次设为<code>Stack</code>、<code>Tile</code>、<code>Separate</code>，分别叠放、平铺和左右分开显示增减按钮。
                </li>
            </ul>
        </section>
    </template>
</body>
</html>
