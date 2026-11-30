<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_checkboxfield_radio.aspx.cs"
    Inherits="FineUI.Pro.Examples.grid.grid_checkboxfield_radio" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
    <style>
        .f-field-body-checkboxlabel {
            white-space: nowrap;
        }

    </style>


</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" Title="表格" EnableCollapse="false" ShowBorder="true" ShowHeader="true" runat="server">
            <Columns>
                <f:RowNumberField />
                <f:RenderField ExpandUnusedSpace="true" MinWidth="150px" DataField="Name" HeaderText="姓名" />
                <f:RenderField ColumnID="Gender" HeaderText="性别" DataField="Gender" RendererFunction="renderGender" />
                <f:RenderField DataField="EntranceYear" HeaderText="入学年份" />
                <f:RenderCheckField RenderAsStaticField="true" DataField="AtSchool" HeaderText="是否在校1" />
                <f:RenderCheckField ColumnID="CheckBoxField1" RenderAsStaticField="false" HeaderText="是否在校1" />
                <f:RenderCheckField ColumnID="CheckBoxField2" RenderAsStaticField="false" HeaderText="是否在校2" DisplayType="Switch" />
                <f:RenderCheckField PreciseClick="true" ColumnID="CheckBoxField3" RenderAsStaticField="false" HeaderText="是否在校3" DisplayType="Radio" />
            </Columns>
            <Listeners>
                <f:Listener Event="checkfieldchange" Handler="onGridCheckFieldChange" />
            </Listeners>
        </f:Grid>
        <br />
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
        function onReadCheckStatesClick(event) {
            var grid = F('<%= Grid1.ClientID %>');
            F.customEvent('CheckSelectedRows', {
                rows: getGridCheckRows(grid, ["CheckBoxField1", "CheckBoxField2", "CheckBoxField3"], true)
            });
            return false;
        }

        function onGridCheckFieldChange(event, rowId, columnId, checked) {
            if (!checked) {
                return;
            }

            // 同一列只保留刚勾选的行。程序清除其它行时不会再触发勾选事件。
            const otherRowIds = [];
            for (const row of Array.from(this.getRowEls())) {
                const otherId = this.getRowId(row);
                if (otherId !== rowId) {
                    otherRowIds.push(otherId);
                }
            }
            setGridCheckColumns(this, otherRowIds, [columnId], false);
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在同一表格对照复选框、开关和单选框三种正文选择外观。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>对照三种正文选择方式</h3>
            <ul>
                <li>分别切换<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>中可勾选的是否在校1、是否在校2、是否在校3。<br />结果：三列分别以普通复选框、开关和单选框显示；在任一列依次勾选两行，该列只保留第二行的勾选，其它列的状态保持原值。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>checkfieldchange</code>（<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>）：勾选一行后，清除同一列其它行的勾选。</li>
                <li><code>DisplayType</code>（<strong>可修改的复选框列</strong>，位于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="表格">表格</strong>）：三个可勾选列分别显示复选框、开关和单选框。</li>
            </ul>
        </section>
    </template>
</body>
</html>
