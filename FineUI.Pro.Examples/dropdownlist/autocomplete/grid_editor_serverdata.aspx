<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_editor_serverdata.aspx.cs"
    Inherits="FineUI.Pro.Examples.dropdownlist.autocomplete.grid_editor_serverdata" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
    <meta name="sourcefiles" content="~/dropdownlist/autocomplete/gridsearch.ashx" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" ShowBorder="true" ShowHeader="true" Title="表格（进入编辑状态后，从自动完成提示框中选择）" EnableCollapse="false"
            Height="350px" runat="server" AllowCellEditing="true" ClicksToEdit="1">
            <Toolbars>
                <f:Toolbar ID="Toolbar1" runat="server">
                    <Items>
                        <f:Button ID="btnNew" Text="新增数据" Icon="Add" runat="server" ClickHandler="onNewClick">
                        </f:Button>
                        <f:Button ID="btnDelete" Text="删除选中行" Icon="Delete" runat="server" ClickHandler="onDeleteClick">
                        </f:Button>
                        <f:ToolbarFill runat="server">
                        </f:ToolbarFill>
                        <f:Button ID="btnReset" Text="重置表格数据" runat="server" ClickHandler="onResetClick">
                        </f:Button>
                    </Items>
                </f:Toolbar>
            </Toolbars>
            <Columns>
                <f:RowNumberField ColumnID="Number" Width="60px" />
                <f:RenderField Width="150px" ColumnID="Name" DataField="Name" HeaderText="姓名" EditGetterFunction="getStudentName"
                    EditSetterFunction="setStudentName">
                    <Editor>
                        <f:DropDownList ID="ddlStudent" EmptyText="请输入汉字“张”试试" runat="server" EnableEdit="true" ForceSelection="false"
                            AutoSelectFirstItem="false" DataUrl="~/dropdownlist/autocomplete/gridsearch.ashx" MinQueryLength="1" EnableQueryCache="true">
                            <Listeners>
                                <f:Listener Event="select" Handler="onStudentSelect" />
                            </Listeners>
                        </f:DropDownList>
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Gender" DataField="Gender" FieldType="Int" RendererFunction="renderGender" HeaderText="性别">
                    <Editor>
                        <f:DropDownList Required="true" runat="server">
                            <f:ListItem Text="男" Value="1" />
                            <f:ListItem Text="女" Value="0" />
                        </f:DropDownList>
                    </Editor>
                </f:RenderField>
                <f:RenderField Hidden="true" ColumnID="EntranceYear" DataField="EntranceYear" FieldType="Int" HeaderText="入学年份">
                    <Editor>
                        <f:NumberBox ID="tbxEditorEntranceYear" NoDecimal="true" NoNegative="true" MinValue="2000" MaxValue="2025" runat="server">
                        </f:NumberBox>
                    </Editor>
                </f:RenderField>
                <f:RenderField Width="150px" Hidden="true" ColumnID="EntranceDate" DataField="EntranceDate" FieldType="Date" Renderer="Date"
                    RendererArgument="yyyy-MM-dd" HeaderText="入学日期">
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
                <f:RenderField ColumnID="Delete" Width="50px" TextAlign="Center" EnableHeaderMenu="false">
                    <Commands>
                        <f:Command CommandName="Delete" Icon="Delete" ConfirmText="删除选中行？" ConfirmTarget="Top" />
                    </Commands>
                </f:RenderField>
            </Columns>
            <Listeners>
                <f:Listener Event="rowcommand" Handler="onGrid1RowCommand" />
            </Listeners>
        </f:Grid>
        <br />
        <f:Button ID="Button2" runat="server" Text="保存数据" OnClick="Button2_Click">
        </f:Button>
        <br />
        <br />
        <f:Label ID="labResult" EncodeText="false" runat="server">
        </f:Label>

    </form>
    <script type="text/javascript">
        var Grid1ClientID = '<%= Grid1.ClientID %>';

        // 删除工具栏中选中的行（先确认）。
        function deleteSelectedRows() {
            F.confirm({
                message: '删除选中行？',
                messageIcon: 'question',
                ok: function() {
                    F(Grid1ClientID).deleteSelectedRows(false);
                }
            });
        }

        function onNewClick(event) {
            F(Grid1ClientID).addNewRecord({
                    "Name": "",
                    "Gender": "1",
                    "EntranceYear": "2000",
                    "EntranceDate": "2000-09-01",
                    "AtSchool": false,
                    "Major": "未知"
                },
                true);
        }

        function onGrid1RowCommand(event, rowId, rowIndex, columnId, commandName) {
            if (commandName === 'Delete') {
                F(Grid1ClientID).deleteRow(rowId);
            }
        }

        function onDeleteClick(event) {
            if (!F(Grid1ClientID).hasSelection()) {
                F.alert({
                    message: '请至少选择一项！',
                    messageIcon: 'information'
                });
                return false;
            }
            deleteSelectedRows();
        }

        function onResetClick(event) {
            F.confirm({
                message: '确定要重置表格数据？',
                ok: function() {
                    F(Grid1ClientID).rejectChanges();
                },
                messageIcon: 'question'
            });
        }


        function renderGender(value) {
            return value == 1 ? '男' : '女';
        }

        // 姓名列保存可见文字，手写姓名与选中的姓名都能直接保存到这一列。
        function getStudentName(editor) {
            return editor.getText();
        }

        function setStudentName(editor, name) {
            editor.setValue(undefined, name || '');
        }

        function onStudentSelect(event, value) {
            const student = this.data.find(item => item.value === value);
            const grid = F(Grid1ClientID);
            const rowId = grid.getSelectedCell()[0];
            // 候选里已经带有该学生的学籍信息。点选姓名即可填好当前行，手写姓名时不触发此事件。
            grid.updateCellValue(rowId, {
                Name: student.text,
                Gender: student.attrs.gender,
                EntranceYear: student.attrs.entranceYear,
                EntranceDate: student.attrs.entranceDate,
                AtSchool: student.attrs.atSchool,
                Major: student.attrs.major
            });
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>为表格姓名单元格接入服务器自动补全，编辑后可以提交表格修改。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>在单元格编辑器内选姓名</h3>
            <ol>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnNew.ClientID %>" title="新增数据">新增数据</strong>，或点击<strong
                        class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格（进入编辑状态后，从自动完成提示框中选择）">表格（进入编辑状态后，从自动完成提示框中选择）</strong>的姓名单元格，输入张并选择候选。<br />结果：当前行显示所选姓名、性别、在校状态和专业，入学年份与日期一并写入隐藏列。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Button2").ClientID %>'
                        title="保存数据">保存数据</strong>。<br />结果：后台读取本轮表格修改，结果区显示修改数据，随后重新绑定表格。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>AllowCellEditing / ClicksToEdit</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格（进入编辑状态后，从自动完成提示框中选择）">表格（进入编辑状态后，从自动完成提示框中选择）</strong>）：允许单击进入单元格编辑；姓名列使用可编辑下拉列表。</li>
                <li><code>DataUrl</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("ddlStudent").ClientID %>' title="请输入汉字“张”试试">姓名</strong>）：候选名称由服务器查询接口返回。
                </li>
                <li><code>attrs</code>（<strong class="example-control-reference" data-example-control="<%= ddlStudent.ClientID %>"
                        title="姓名">姓名</strong>）：候选携带性别、入学年份、入学日期、在校状态和专业，选中后在浏览器内回填。</li>
            </ul>
        </section>
    </template>
</body>
</html>
