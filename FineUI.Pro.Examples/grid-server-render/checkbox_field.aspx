<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="checkbox_field.aspx.cs" Inherits="FineUI.Pro.Examples.grid_server_render.checkbox_field" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>复选框列（已废弃）</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" runat="server" DataIDField="Id" DataKeyNames="Id,Name" IsFluid="true" ShowHeader="true" Title="复选框列（已废弃）"
            OnRowCommand="Grid1_RowCommand">
            <Columns>
                <f:RowNumberField ColumnID="Number" />
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="姓名" />
                <f:CheckBoxField ColumnID="StaticCheck" DataField="AtSchool" HeaderText="静态状态" RenderAsStaticField="true" />
                <f:CheckBoxField ColumnID="EditableCheck" DataField="AtSchool" HeaderText="点击后回发" RenderAsStaticField="false" CommandName="Check" />
            </Columns>
        </f:Grid>

        <f:Label ID="labResult" runat="server" />
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>本页仅演示旧项目中 <code>CheckBoxField</code> 的勾选状态回发。该列已废弃，不再推荐使用，新项目请使用 <code>RenderCheckField</code>。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>读取旧列的勾选状态</h3>
            <p>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                    title="复选框列（已废弃）">复选框列（已废弃）</strong>中取消首行<strong>点击后回发</strong>的勾选。<br />结果：后台收到行命令后通过 <code>GetCheckedState</code> 读取状态，表格下方显示行 ID 为
                <code>101</code>，选中状态为 <code>False</code>。同一行的<strong>静态状态</strong>保留原值，不能点击修改。
            </p>
            <h3><i class="f-icon f-iconfont f-iconfont-info" aria-hidden="true"></i>兼容限制与迁移</h3>
            <p>可交互的旧列需要按行回传所有勾选状态，不支持表格快速过滤。迁移后可通过行数据读取当前值，需要后台处理时主动提交，启用单元格编辑后也可读取修改记录。</p>
            <p>参阅<a href="https://fineui.com/blog/2026/12/20261223_pro_render_check_field/" target="_blank" rel="noopener noreferrer">FineUI.Pro 从 CheckBoxField
                    迁移到 RenderCheckField</a>。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>RenderAsStaticField</code>（<strong>静态状态</strong>和<strong>点击后回发</strong>两列，位于<strong class="example-control-reference"
                        data-example-control='<%= Grid1.ClientID %>' title="复选框列（已废弃）">复选框列（已废弃）</strong>）：静态列初始为 <code>true</code>，只显示状态。交互列初始为
                    <code>false</code>，允许切换勾选。
                </li>
                <li><code>CommandName</code>（<strong>点击后回发</strong>列，位于<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="复选框列（已废弃）">复选框列（已废弃）</strong>）：初始为 <code>Check</code>，后台在行命令事件中识别这次点击。</li>
            </ul>
        </section>
    </template>
</body>
</html>
