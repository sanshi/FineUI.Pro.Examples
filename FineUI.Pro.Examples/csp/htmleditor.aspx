<%@ Page Language="C#" ValidateRequest="false" AutoEventWireup="true" CodeBehind="htmleditor.aspx.cs" Inherits="FineUI.Pro.Examples.csp.htmleditor" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" CspScripts="true" CspScriptsAllowNonce="true" CspScriptsAllowUnsafeInline="false" runat="server" />
        <f:SimpleForm ID="SimpleForm1" IsFluid="true" BodyPadding="10px" runat="server" LabelAlign="Top" EnableCollapse="false" Title="表单">
            <Items>
                <f:HtmlEditor runat="server" Label="文本编辑器" ID="HtmlEditor1" Height="250px">
                </f:HtmlEditor>
                <f:TextArea ID="TextArea1" Label="多行文本框" runat="server" Height="150px"
                    Text="FineUI的使命是创建 No JavaScript，No CSS，No UpdatePanel，No ViewState 的网站应用程序。">
                </f:TextArea>
                <f:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="获取 HTML 编辑器的内容" CssClass="marginr">
                </f:Button>
                <f:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="设置 HTML 编辑器的内容">
                </f:Button>
            </Items>
        </f:SimpleForm>
        <br />
        <br />

    </form>
    <script nonce="<%= PageManager.Instance.CspScriptsNonceValue %>" type="text/javascript">
        console.log('Hello world!');

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>演示在使用 nonce 的 CSP 下使用内置富文本编辑器，并通过后台读取和设置 HTML。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-refresh" aria-hidden="true"></i>往返提交编辑器内容</h3>
            <ol>
                <li>
                    在<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("TextArea1").ClientID %>'
                        title="多行文本框">多行文本框</strong>输入 <code>&lt;p&gt;CSP 编辑器测试&lt;/p&gt;</code>，点击<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Button2").ClientID %>' title="设置 HTML 编辑器的内容">设置 HTML
                        编辑器的内容</strong>。<br />
                    结果：后台读取多行文本框，编辑器显示 CSP 编辑器测试。
                </li>
                <li>
                    点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Button1").ClientID %>'
                        title="获取 HTML 编辑器的内容">获取 HTML 编辑器的内容</strong>。<br />
                    结果：后台读取编辑器当前的 HTML 并写回多行文本框。
                </li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-info" aria-hidden="true"></i>检查脚本策略</h3>
            <p>打开浏览器开发者工具，刷新页面并检查页面响应的 <code>Content-Security-Policy</code>。可信页面脚本带有与响应头匹配的 nonce，控制台输出 <code>Hello world!</code>。</p>
            <p>Pro 的现有回发仍需执行后台返回的脚本，响应头保留 <code>unsafe-eval</code>。</p>
            <p>关于第三方库依赖内联脚本时的限制，参见<a target="_blank" href="https://fineui.com/docs/#/Questions/5000_CSP_unsafe_inline">内联脚本与 CSP</a>。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>Editor</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("HtmlEditor1").ClientID %>' title="文本编辑器">文本编辑器</strong>）：省略此配置时使用默认值
                    <code>Default</code>，加载内置编辑器。
                </li>
                <li><code>CspScriptsAllowNonce</code>（<strong>页面的 PageManager</strong>）：初始为 <code>true</code>，允许带本次请求 nonce 的页面脚本执行。</li>
                <li><code>CspScriptsAllowUnsafeInline</code>（<strong>页面的 PageManager</strong>）：初始为 <code>false</code>，内联脚本须通过 nonce 授权。</li>
            </ul>
        </section>
    </template>
</body>
</html>
