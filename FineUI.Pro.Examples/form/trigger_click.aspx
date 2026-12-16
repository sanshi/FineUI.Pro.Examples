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
                <f:TriggerBox runat="server" ID="tbxProduct" Label="商品编号">
                    <Triggers>
                        <f:Trigger Name="Search" IsDefault="true" IconFont="_Search" ToolTip="查询"
                            ClickHandler="onCheckProductClick" OnClick="tbxProduct_Search_Click" />
                        <f:Trigger Name="Details" IconFont="_Info" ToolTip="详情"
                            ClickHandler="onCheckProductClick" OnClick="tbxProduct_Details_Click" />
                    </Triggers>
                </f:TriggerBox>
            </Items>
        </f:SimpleForm>
    </form>
    <script>
        function onCheckProductClick(event) {
            if (!this.getValue().trim()) {
                F.alert('请输入商品编号');
                return false;
            }
        }
    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>两个触发按钮共用客户端检查，输入非空后分别执行各自的后台点击事件。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-check" aria-hidden="true"></i>取消或执行回发</h3>
            <ol>
                <li>
                    保持<strong class="example-control-reference"
                        data-example-control="<%= tbxProduct.ClientID %>" title="商品编号">商品编号</strong>为空，点击<strong>查询</strong>。<br />
                    结果：浏览器提示<code>请输入商品编号</code>，取消本次回发。
                </li>
                <li>
                    输入<code>P101</code>后点击<strong>查询</strong>。<br />
                    结果：查询事件回发一次，后台读取当前编号并提示<code>查询：P101</code>。
                </li>
                <li>
                    将编号改为<code>P202</code>，点击<strong>详情</strong>。<br />
                    结果：详情事件回发一次，后台读取新编号并提示<code>详情：P202</code>。
                </li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>回车执行查询</h3>
            <p>在<strong class="example-control-reference" data-example-control="<%= tbxProduct.ClientID %>" title="商品编号">商品编号</strong>中输入 <code>P303</code>，按回车。<br />
                结果：页面回发一次，后台提示<code>查询：P303</code>，不会执行详情操作。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>IsDefault</code>（<strong class="example-control-reference" data-example-control="<%= tbxProduct.ClientID %>" title="商品编号">商品编号</strong>的查询按钮）：设为 <code>true</code>，将查询指定为输入框的默认操作。多个按钮只能指定一个默认操作。</li>
                <li>
                    <code>ClickHandler</code>（<strong class="example-control-reference"
                        data-example-control="<%= tbxProduct.ClientID %>" title="商品编号">商品编号</strong>的两个触发按钮）：
                    都先执行<code>onCheckProductClick</code>，输入为空或只有空格时返回<code>false</code>，取消回发。
                </li>
                <li>
                    <code>OnClick</code>（<strong class="example-control-reference"
                        data-example-control="<%= tbxProduct.ClientID %>" title="商品编号">商品编号</strong>的两个触发按钮）：
                    查询由<code>tbxProduct_Search_Click</code>处理，详情由<code>tbxProduct_Details_Click</code>处理。
                </li>
            </ul>
        </section>
    </template>
</body>
</html>
