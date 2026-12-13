<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="trigger_position.aspx.cs" Inherits="FineUI.Pro.Examples.form.trigger_position" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>触发按钮位置与显隐</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:SimpleForm runat="server" ID="SimpleForm1" IsFluid="true" BodyPadding="10" Title="触发按钮位置与显隐" ShowHeader="true">
            <Items>
                <f:TextBox runat="server" ID="tbxOrder" Label="订单编号" AutoShowClearIcon="true">
                    <Triggers>
                        <f:Trigger Name="Recent" IconFont="History" ToolTip="最近使用" ClickHandler="onRecentOrderClick" Position="Left"></f:Trigger>
                        <f:Trigger Name="Find" IconFont="Search" ToolTip="查找订单" ClickHandler="onFindOrderClick"></f:Trigger>
                        <f:Trigger Name="Shipping" IconFont="Truck" ToolTip="查看物流" ClickHandler="onShowShippingClick" Enabled="false"></f:Trigger>
                    </Triggers>
                </f:TextBox>
                <f:Button runat="server" ID="btnCancelShipment" MarginRight="8" Text="取消发货" ClickHandler="onCancelShipmentClick"></f:Button>
                <f:Button runat="server" ID="btnFind" Text="切换查找按钮" ClickHandler="onToggleFindClick"></f:Button>
            </Items>
        </f:SimpleForm>
    </form>
    <script>
        var tbxOrderClientID = '<%= tbxOrder.ClientID %>';

        let shipped = true;
        let showFind = true;

        function refreshShipping() {
            const field = F(tbxOrderClientID);
            const ready = field.getValue() === 'SO101' && shipped;
            field.getTrigger('Shipping').setEnabled(ready);
            return ready;
        }

        function onRecentOrderClick(event) {
            this.setValue('SO101');
            refreshShipping();
        }

        function onFindOrderClick(event) {
            if (!['SO101', 'SO102'].includes(this.getValue())) {
                F.alert('未找到订单');
                return;
            }
            F.alert(refreshShipping() ? '已发货' : '未发货');
        }

        function onShowShippingClick(event) {
            if (refreshShipping()) {
                F.alert('SO101 已到达上海转运中心');
            }
        }

        function onCancelShipmentClick(event) {
            shipped = false;
            refreshShipping();
        }

        function onToggleFindClick(event) {
            showFind = !showFind;
            F(tbxOrderClientID).getTrigger('Find').setVisible(showFind);
        }

        F.ready(function() {
            F(tbxOrderClientID).on('input', refreshShipping);
            F(tbxOrderClientID).on('cleariconclick', refreshShipping);
        });

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>分别设置输入框左右两侧按钮的位置和可用状态。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>操作与结果</h3>
            <ol>
                <li>点击左侧最近使用。<br />结果：回填已发货订单 <code>SO101</code>，可查看物流。<strong class="example-control-reference"
                        data-example-control="<%= btnCancelShipment.ClientID %>" title="取消发货">取消发货</strong>后物流按钮禁用。</li>
                <li>输入未发货订单 <code>SO102</code>。<br />结果：点查找订单查看状态。<strong class="example-control-reference" data-example-control="<%= btnFind.ClientID %>"
                        title="切换查找按钮">切换查找按钮</strong>只改变该按钮的可见性。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>Position</code>（<strong class="example-control-reference" data-example-control="<%= tbxOrder.ClientID %>"
                        title="订单编号">订单编号</strong>）：最近使用位于 <code>Left</code>，查找和查看物流在右侧。</li>
            </ul>
        </section>
    </template>
</body>
</html>
