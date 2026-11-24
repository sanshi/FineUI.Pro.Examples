<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="email.aspx.cs" Inherits="FineUI.Pro.Examples.dropdownlist.autocomplete.email" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm ID="SimpleForm1" IsFluid="true" runat="server" BodyPadding="10px" EnableCollapse="false" Title="简单表单">
            <Items>
                <f:DropDownList ID="ddlEmail" runat="server" Label="邮箱" EnableEdit="true" ForceSelection="false" AutoSelectFirstItem="false"
                    EmptyText="随便输入个字母试试">
                </f:DropDownList>
            </Items>
        </f:SimpleForm>
    </form>
    <script>
        F.ready(function() {
            const field = F('<%= ddlEmail.ClientID %>');
            const domains = ['qq.com', '163.com', 'gmail.com', 'outlook.com', '126.com', 'sina.com',
                'yahoo.com', 'sohu.com', 'foxmail.com', 'live.com', 'mail.ustc.edu.cn'
            ];
            const input = field.inputEl[0];
            input.addEventListener('input', function() {
                const draft = input.value;
                const start = input.selectionStart;
                const end = input.selectionEnd;
                const emails = draft && !draft.includes('@') ? domains.map(domain => draft + '@' + domain) : [];
                // 刷新候选后保留输入位置，便于在地址中间继续修改用户名。
                field.loadData(emails);
                field.setValue(undefined, draft, true);
                input.setSelectionRange(start, end);
            });
        });

    </script>

    <template id="example-description">
        <section aria-label="页面描述">
            <p>根据输入的用户名在浏览器中补全常见邮箱地址，也可使用自己的域名。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>补全邮箱地址</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control="<%= ddlEmail.ClientID %>" title="邮箱">邮箱</strong>输入
                    <code>abc</code>。<br />结果：候选中显示
                    <code>abc@qq.com</code> 和 <code>abc@gmail.com</code>。
                </li>
                <li>选择 <code>abc@qq.com</code> 后输入框显示完整地址；改填 <code>abc@example.org</code> 并离开输入框，保留手写地址。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ForceSelection</code>（<strong class="example-control-reference" data-example-control="<%= ddlEmail.ClientID %>"
                        title="邮箱">邮箱</strong>）：初始为 <code>false</code>，允许保留列表外的文字。</li>
            </ul>
        </section>
    </template>
</body>
</html>
