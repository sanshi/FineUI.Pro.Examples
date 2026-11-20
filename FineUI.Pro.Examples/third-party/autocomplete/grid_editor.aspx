<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_editor.aspx.cs"
    Inherits="FineUI.Pro.Examples.autocomplete.grid_editor" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <%-- 第三方插件需要完整 jQuery，在 FineUI 运行时之前加载。 --%>
    <asp:PlaceHolder runat="server">
        <script src="<%= PageContext.ResolveUrl("~/res/third-party/jquery/jquery.min.js") %>">
        </script>
    </asp:PlaceHolder>
    <title></title>
    <%-- 将资源表达式放在独立容器内，保持 head 可追加控件，确保 FineUI 能插入公共脚本和样式。 --%>
    <asp:PlaceHolder runat="server">
        <link rel="stylesheet" href="<%= PageContext.ResolveUrl("~/res/third-party/jqueryuiautocomplete/jquery-ui.css") %>" />
    </asp:PlaceHolder>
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
                <f:RenderField Width="150px" ColumnID="Name" DataField="Name" HeaderText="姓名">
                    <Editor>
                        <f:TextBox ID="tbxEditorName" EmptyText="请输入汉字“张”试试" runat="server">
                        </f:TextBox>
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
        注：新增一行数据，在[姓名]列输入字符 - 张，会有自动完成提示列表出现。
        <br />
        <br />
        <f:Button ID="Button2" runat="server" Text="保存数据" OnClick="Button2_Click">
        </f:Button>
        <br />
        <br />
        <f:Label ID="labResult" EncodeText="false" runat="server">
        </f:Label>

    </form>

    <script src="<%= PageContext.ResolveUrl("~/res/third-party/jqueryuiautocomplete/jquery-ui.js") %>" type="text/javascript">
    </script>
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

        var tbxEditorNameClientID = '<%= tbxEditorName.ClientID %>';
        var gridClientID = '<%= Grid1.ClientID %>';

        function renderGender(value) {
            return value == 1 ? '男' : '女';
        }

        F.ready(function() {

            var availableUsers = [{
                value: '张萍萍',
                gender: 0,
                entranceYear: 2000,
                entranceDate: '2000-09-01',
                atSchool: true,
                major: '材料科学与工程系'
            }, {
                value: '张飞',
                gender: 1,
                entranceYear: 2001,
                entranceDate: '2001-09-01',
                atSchool: false,
                major: '化学系'
            }, {
                value: '张婷婷',
                gender: 0,
                entranceYear: 2008,
                entranceDate: '2008-09-01',
                atSchool: true,
                major: '化学系'
            }, {
                value: '张国',
                gender: 1,
                entranceYear: 2002,
                entranceDate: '2002-09-01',
                atSchool: false,
                major: '数学系'
            }, {
                value: '张兰兰',
                gender: 0,
                entranceYear: 2006,
                entranceDate: '2006-09-01',
                atSchool: true,
                major: '物理系'
            }, {
                value: '张超',
                gender: 1,
                entranceYear: 2012,
                entranceDate: '2012-09-01',
                atSchool: true,
                major: '材料科学与工程系'
            }];

            F(tbxEditorNameClientID).el.find('input').autocomplete({
                source: availableUsers,
                select: function(event, ui) {
                    var grid = F(gridClientID);

                    // 当前选中的单元格（也就是正在编辑的单元格）
                    var selectedCell = grid.getSelectedCell();
                    var rowId = selectedCell[0];

                    // 对象中的键是列 ID，可用同一种写法更新一个或多个单元格。
                    // API：https://fineui.com/js/api/FineUI.Grid.html#updateCellValue
                    grid.updateCellValue(rowId, {
                        'Name': ui.item.value,
                        'Gender': ui.item.gender,
                        'EntranceYear': ui.item.entranceYear,
                        'EntranceDate': ui.item.entranceDate,
                        'AtSchool': ui.item.atSchool,
                        'Major': ui.item.major
                    });

                    return false;
                }
            });

        });

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>为表格姓名单元格接入本地自动补全，编辑后可以提交表格修改。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>在单元格编辑器内选姓名</h3>
            <ol>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格（进入编辑状态后，从自动完成提示框中选择）">表格（进入编辑状态后，从自动完成提示框中选择）</strong>的姓名单元格，输入张并选择候选。<br />结果：候选名称回填当前行姓名，自动补全不会修改其它行。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Button2").ClientID %>'
                        title="保存数据">保存数据</strong>。<br />结果：后台读取本轮表格修改，结果区显示修改数据，随后重新绑定表格。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>AllowCellEditing / ClicksToEdit</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格（进入编辑状态后，从自动完成提示框中选择）">表格（进入编辑状态后，从自动完成提示框中选择）</strong>）：允许单击进入单元格编辑；自动补全绑定到该列实际文本编辑器。</li>
                <li><code>autocomplete.source</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("tbxEditorName").ClientID %>'
                        title="请输入汉字“张”试试">请输入汉字张试试</strong>）：候选名称来自页面中的本地数据。</li>
            </ul>
        </section>
    </template>
</body>
</html>
