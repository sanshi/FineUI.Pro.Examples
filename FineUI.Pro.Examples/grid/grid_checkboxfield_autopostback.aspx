<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_checkboxfield_autopostback.aspx.cs"
    Inherits="FineUI.Pro.Examples.grid.grid_checkboxfield_autopostback" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>


</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" Title="表格" EnableCollapse="false" ShowBorder="true" ShowHeader="true" runat="server"
            OnRowCommand="Grid1_RowCommand">
            <Columns>
                <f:RowNumberField />
                <f:RenderField DataField="Name" HeaderText="姓名" />
                <f:RenderField ColumnID="Gender" HeaderText="性别" DataField="Gender" RendererFunction="renderGender" />
                <f:RenderField DataField="EntranceYear" HeaderText="入学年份" />
                <f:RenderCheckField RenderAsStaticField="true" DataField="AtSchool" HeaderText="是否在校" />
                <f:RenderCheckField ColumnID="CheckBoxField2" RenderAsStaticField="false" DataField="AtSchool" HeaderText="是否在校" />
                <f:RenderField ColumnID="Major" HeaderText="所学专业" ExpandUnusedSpace="true" MinWidth="150px" DataField="Major" RendererFunction="renderMajor" />
                <f:RenderField ColumnID="Action1" Width="60px">
                    <Commands>
                        <f:Command CommandName="Action1" Text="按钮 1" />
                    </Commands>
                </f:RenderField>
                <f:RenderField ColumnID="Action2" Width="60px">
                    <Commands>
                        <f:Command CommandName="Action2" Text="按钮 2" />
                    </Commands>
                </f:RenderField>
            </Columns>
            <Listeners>
                <f:Listener Event="checkfieldchange" Handler="onGridCheckFieldChange" />
            </Listeners>
        </f:Grid>
        <br />
        <f:Button ID="Button1" runat="server" Text="选中行复选框的状态" ClickHandler="onReadCheckStatesClick">
        </f:Button>
        <br />
        <f:Label ID="labResult" EncodeText="false" runat="server">
        </f:Label>
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid-extra.js") %>"></script>
    <script>
        const Grid1ClientID = '<%= Grid1.ClientID %>';

        function onGridCheckFieldChange(event, rowId, columnId, checked) {
            if (columnId !== 'CheckBoxField2') {
                return;
            }
            F.customEvent('GridCheckChanged', {
                rowId: rowId,
                columnId: columnId,
                isChecked: checked
            });
        }

        function onReadCheckStatesClick(event) {
            var grid = F(Grid1ClientID);
            F.customEvent('CheckSelectedRows', {
                rows: getGridCheckRows(grid, ["CheckBoxField2"], true)
            });
            return false;
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在可编辑复选框改变后主动回发，把当前行及新的勾选状态交给后台处理。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>切换复选框并读取新状态</h3>
            <ul>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>中一行可勾选的是否在校复选框。<br />结果：复选框先在浏览器切换，本页脚本再提交行标识及新状态；后台提示对应行的信息和当前勾选状态。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>checkfieldchange</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="表格">表格</strong>）：用户勾选或取消时，将行标识和新的勾选状态交给回发处理函数。
                </li>
                <li><code>F.customEvent</code>（<strong>页面脚本</strong>，作用于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>）：本页在复选框改变后主动提交当前行的数据；后台按本轮参数处理，不依靠首次绑定值。</li>
            </ul>
        </section>
    </template>
</body>
</html>
