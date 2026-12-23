<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grideditor_setcolumnvalue.aspx.cs"
    Inherits="FineUI.Pro.Examples.grideditor.grideditor_setcolumnvalue" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" ShowBorder="true" ShowHeader="true" Title="表格（单击编辑）" EnableCollapse="false" runat="server"
            AllowCellEditing="true" ClicksToEdit="1">
            <Columns>
                <f:RowNumberField />
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="姓名">
                    <Editor>
                        <f:TextBox ID="tbxEditorName" Required="true" runat="server">
                        </f:TextBox>
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Gender" DataField="Gender" FieldType="Int" RendererFunction="renderGender" HeaderText="性别">
                    <Editor>
                        <f:DropDownList ID="ddlGender" Required="true" runat="server">
                            <f:ListItem Text="男" Value="1" />
                            <f:ListItem Text="女" Value="0" />
                        </f:DropDownList>
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="EntranceYear" DataField="EntranceYear" FieldType="Int" HeaderText="入学年份">
                    <Editor>
                        <f:NumberBox ID="tbxEditorEntranceYear" NoDecimal="true" NoNegative="true" MinValue="2000" MaxValue="2025" runat="server">
                        </f:NumberBox>
                    </Editor>
                </f:RenderField>
                <f:RenderField Width="150px" ColumnID="EntranceDate" DataField="EntranceDate" FieldType="Date" Renderer="Date" RendererArgument="yyyy-MM-dd"
                    HeaderText="入学日期">
                    <Editor>
                        <f:DatePicker ID="DatePicker1" Required="true" runat="server">
                        </f:DatePicker>
                    </Editor>
                </f:RenderField>
                <f:RenderCheckField ColumnID="AtSchool" DataField="AtSchool" HeaderText="是否在校" />
                <f:RenderField ColumnID="Major" DataField="Major" ExpandUnusedSpace="true" MinWidth="150px" HeaderText="所学专业">
                    <Editor>
                        <f:TextBox ID="tbxEditorMajor" Required="true" runat="server">
                        </f:TextBox>
                    </Editor>
                </f:RenderField>
            </Columns>
        </f:Grid>
        <br />
        <f:Button CssClass="marginr" ID="btnUpdateGender" runat="server" Text="[性别]全部更新为男" ClickHandler="onUpdateGenderClick"></f:Button>
        <f:Button CssClass="marginr" ID="btnUpdateEntranceYear" runat="server" Text="[入学年份]全部更新为2008" ClickHandler="onUpdateEntranceYearClick"></f:Button>
        <f:Button CssClass="marginr" ID="btnUpdateAtSchoolTrue" runat="server" Text="[是否在校]全部更新为TRUE" ClickHandler="onUpdateAtSchoolTrueClick"></f:Button>
        <f:Button ID="btnUpdateAtSchoolFalse" runat="server" Text="[是否在校]全部更新为FALSE" ClickHandler="onUpdateAtSchoolFalseClick"></f:Button>
        <br />
        <br />
        <f:Button ID="Button2" runat="server" Text="保存数据" OnClick="Button2_Click">
        </f:Button>
        <br />
        <br />
        <f:Label ID="labResult" EncodeText="false" runat="server">
        </f:Label>
        <br />

    </form>
    <script>
        var gridClientID = '<%= Grid1.ClientID %>';

        function renderGender(value) {
            return value == 1 ? '男' : '女';
        }

        function resolveRows(columnId, newValue) {
            var grid = F(gridClientID);
            grid.forEachPageRow(row => {
                // 对象中的键是列 ID，可用同一种写法更新一个或多个单元格。
                // API：https://fineui.com/js/api/FineUI.Grid.html#updateCellValue
                grid.updateCellValue(row.id, {
                    [columnId]: newValue
                });
            });
        }

        function onUpdateGenderClick(event) {
            resolveRows('Gender', 1);
        }

        function onUpdateEntranceYearClick(event) {
            resolveRows('EntranceYear', 2008);
        }

        function onUpdateAtSchoolTrueClick(event) {
            resolveRows('AtSchool', true);
        }

        function onUpdateAtSchoolFalseClick(event) {
            resolveRows('AtSchool', false);
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>一次更新整列的年份或布尔值，让每条记录使用指定的新值。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-refresh" aria-hidden="true"></i>批量更新整列</h3>
            <ul>
                <li>点击<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("btnUpdateEntranceYear").ClientID %>'
                        title="[入学年份]全部更新为2008">[入学年份]全部更新为2008</strong>。<br />结果：各行<strong>入学年份</strong>立即变为 2008，并作为本轮修改等待保存。</li>
                <li>分别点击<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("btnUpdateAtSchoolTrue").ClientID %>'
                        title="[是否在校]全部更新为TRUE">[是否在校]全部更新为TRUE</strong>与<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("btnUpdateAtSchoolFalse").ClientID %>'
                        title="[是否在校]全部更新为FALSE">[是否在校]全部更新为FALSE</strong>。<br />结果：<strong>是否在校</strong>整列依次全部勾选、全部取消，其他列的数据保留。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>forEachPageRow / updateCellValue</code>（<strong>页面脚本</strong>，作用于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="表格（单击编辑）">表格（单击编辑）</strong>）：遍历当前记录，分别按
                    EntranceYear 与 AtSchool 列标识更新；操作在浏览器中完成。</li>
            </ul>
        </section>
    </template>
</body>
</html>
