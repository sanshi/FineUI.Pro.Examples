<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="custom_display.aspx.cs"
    Inherits="FineUI.Pro.Examples.dropdownlist.autocomplete.custom_display" %>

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
                <f:DropDownList ID="ddlProject" ItemRendererFunction="renderProjectItem" runat="server" Label="标题" EnableEdit="true" ForceSelection="false"
                    AutoSelectFirstItem="false" EmptyText="输入字母 j 试试">
                    <Listeners>
                        <f:Listener Event="select" Handler="onProjectSelect" />
                    </Listeners>
                </f:DropDownList>
                <f:TextBox ID="TextBox2" Label="值" runat="server">
                </f:TextBox>
                <f:TextBox ID="TextBox3" Label="描述" runat="server">
                </f:TextBox>
            </Items>
        </f:SimpleForm>

    </form>
    <script>
        const TextBox2ClientID = '<%= TextBox2.ClientID %>';
        const TextBox3ClientID = '<%= TextBox3.ClientID %>';
        const ddlProjectClientID = '<%= ddlProject.ClientID %>';

        function renderProjectItem(item) {
            const title = F.htmlEncode(item.text);
            const description = F.htmlEncode(item.attrs?.['data-description'] ?? '');
            return '<strong>' + title + '</strong><br>' + description;
        }

        function onProjectSelect(event, value) {
            const selected = this.data.find(item => item.value === value);
            F(TextBox2ClientID).setValue(selected.value);
            F(TextBox3ClientID).setValue(selected.attrs['data-description']);
        }

        F.ready(function() {
            const field = F(ddlProjectClientID);
            const projects = [{
                    value: 'jquery',
                    text: 'jQuery',
                    description: 'the write less, do more, JavaScript library'
                },
                {
                    value: 'jquery-ui',
                    text: 'jQuery UI',
                    description: 'the official user interface library for jQuery'
                },
                {
                    value: 'sizzlejs',
                    text: 'Sizzle JS',
                    description: 'a pure-JavaScript CSS selector engine'
                }
            ];
            field.loadData(projects.map(project => ({
                value: project.value,
                text: project.text,
                enabled: true,
                // 本地过滤同时匹配标题和说明，例如输入 interface 可以找到 jQuery UI。
                display: F.htmlEncode(project.text + ' ' + project.description),
                attrs: {
                    'data-description': project.description
                }
            })));
        });

    </script>

    <template id="example-description">
        <section aria-label="页面描述">
            <p>候选项目分两行显示标题和说明，选中后分别回填项目编码和描述。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>选择项目并回填</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control="<%= ddlProject.ClientID %>" title="标题">标题</strong>输入
                    <code>j</code>。<br />结果：候选分行显示项目名称和描述。
                </li>
                <li>选择 <code>jQuery</code>，<strong class="example-control-reference" data-example-control="<%= TextBox2.ClientID %>" title="值">值</strong>显示
                    <code>jquery</code>，<strong class="example-control-reference" data-example-control="<%= TextBox3.ClientID %>"
                        title="描述">描述</strong>显示对应的项目说明。
                </li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>ItemRendererFunction</code>（<strong class="example-control-reference" data-example-control="<%= ddlProject.ClientID %>"
                        title="标题">标题</strong>）：候选分行展示标题与说明，选中后输入框只显示标题。</li>
                <li><code>attrs</code>（<strong class="example-control-reference" data-example-control="<%= ddlProject.ClientID %>"
                        title="标题">标题</strong>）：携带项目说明，浏览器直接读取并回填描述。</li>
            </ul>
        </section>
    </template>
</body>
</html>
