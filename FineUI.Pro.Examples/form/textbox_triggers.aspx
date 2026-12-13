<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="textbox_triggers.aspx.cs" Inherits="FineUI.Pro.Examples.form.textbox_triggers" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>多个自定义触发按钮</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm runat="server" ID="SimpleForm1" IsFluid="true" BodyPadding="10" Title="多个自定义触发按钮" ShowHeader="true">
            <Items>
                <f:TextBox runat="server" ID="tbxCustomer" Label="客户" AutoShowClearIcon="true">
                    <Triggers>
                        <f:Trigger Name="Search" IconFont="Search" ToolTip="查询客户" ClickHandler="onSearchCustomerClick"></f:Trigger>
                        <f:Trigger Name="Add" IconFont="Plus" ToolTip="新增客户" ClickHandler="onAddCustomerClick"></f:Trigger>
                        <f:Trigger Name="Details" IconFont="Info" ToolTip="查看客户详情" ClickHandler="onShowCustomerClick" Enabled="false"></f:Trigger>
                    </Triggers>
                </f:TextBox>
            </Items>
        </f:SimpleForm>
    </form>
    <script>
        var tbxCustomerClientID = '<%= tbxCustomer.ClientID %>';

        const customers = [
            ['C101', '华东商贸'],
            ['C102', '华北机电']
        ];
        let currentCustomer;

        function selectCustomer(customer) {
            currentCustomer = customer;
            const field = F(tbxCustomerClientID);
            field.getTrigger('Details').setEnabled(!!customer);
            if (customer) {
                field.setValue(customer[1]);
            }
        }

        function onSearchCustomerClick(event) {
            const keyword = this.getValue().trim();
            const matches = customers.filter(row => row[1].includes(keyword));
            selectCustomer(matches.length === 1 ? matches[0] : null);
            if (matches.length !== 1) {
                F.alert('请填写能唯一匹配客户的名称');
            }
        }

        function onAddCustomerClick(event) {
            F.prompt({
                title: '新增客户',
                message: '客户名称',
                ok(value) {
                    const name = value.trim();
                    if (!name || customers.some(row => row[1] === name)) {
                        F.alert('请填写不重复的客户名称');
                        return;
                    }
                    const customer = ['C' + (101 + customers.length), name];
                    customers.push(customer);
                    selectCustomer(customer);
                }
            });
        }

        function onShowCustomerClick(event) {
            if (currentCustomer) {
                F.alert(F.htmlEncode(currentCustomer.join(' ')));
            }
        }

        F.ready(function() {
            const field = F(tbxCustomerClientID);
            field.on('input', () => selectCustomer(null));
            field.on('cleariconclick', () => selectCustomer(null));
        });

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在客户输入框内并排放置查询、新增、详情和清空操作。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>操作与结果</h3>
            <ol>
                <li>输入华东。<br />结果：点击查询客户，回填华东商贸并启用详情。点击查看客户详情，弹窗显示 <code>C101</code> 和客户名称。</li>
                <li>点击新增客户。<br />结果：在空白窗口输入新名称并确定，当前页选中新客户。取消保留原客户。</li>
                <li>修改文字或清空后详情不可用。新增记录只在本页保留。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>Triggers</code>（<strong class="example-control-reference" data-example-control="<%= tbxCustomer.ClientID %>"
                        title="客户">客户</strong>）：按声明顺序添加查询、新增和详情，详情初始禁用。</li>
            </ul>
        </section>
    </template>
</body>
</html>
