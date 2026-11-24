<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grideditor_progress.aspx.cs"
    Inherits="FineUI.Pro.Examples.grideditor.grideditor_progress" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" ShowBorder="true" ShowHeader="true" Title="表格" EnableCollapse="false" runat="server"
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
                <f:RenderField Width="200px" ColumnID="Progress1" DataField="Progress1" FieldType="Int" HeaderText="进度条1" RendererFunction="renderProgress1" />
                <f:RenderField Width="200px" ColumnID="Progress2" DataField="Progress2" FieldType="Int" HeaderText="进度条2" RendererFunction="renderProgress2" />
                <f:RenderField ColumnID="Major" DataField="Major" ExpandUnusedSpace="true" MinWidth="150px" HeaderText="所学专业">
                    <Editor>
                        <f:TextBox ID="tbxEditorMajor" Required="true" runat="server">
                        </f:TextBox>
                    </Editor>
                </f:RenderField>
            </Columns>
        </f:Grid>
        <br />
        <f:Button ID="Button1" runat="server" Text="[进度条1]加5%" MarginRight="5" ClickHandler="onIncreaseProgressClick">
        </f:Button>
        <f:Button ID="Button3" runat="server" Text="[进度条1]减5%" ClickHandler="onDecreaseProgressClick">
        </f:Button>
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
        var grid1ClientID = '<%= Grid1.ClientID %>';

        function renderGender(value) {
            return value == 1 ? '男' : '女';
        }


        function renderProgress1(value) {
            return F.progressHtml(value, {
                textVisible: true
            });
        }

        function renderProgress2(value) {
            return F.progressHtml(value, {
                height: 15,
                textVisible: true,
                textInside: true
            });
        }


        function changeProgress1(increment) {
            var grid1 = F(grid1ClientID);
            grid1.getRowEls().each(function() {
                var rowEl = this;
                const progressEl = rowEl.querySelector('.f-grid-cell-Progress1 .f-progressbar-outer');
                var progressValue = parseInt(progressEl.dataset.progressvalue);

                progressValue += increment;

                if (progressValue > 100) {
                    progressValue = 100;
                } else if (progressValue < 0) {
                    progressValue = 0;
                }

                // 对象中的键是列 ID，可用同一种写法更新一个或多个单元格。
                // API：https://fineui.com/js/api/FineUI.Grid.html#updateCellValue
                grid1.updateCellValue(rowEl, {
                    Progress1: progressValue
                });
            });
        }

        function onIncreaseProgressClick(event) {
            changeProgress1(5);
        }

        function onDecreaseProgressClick(event) {
            changeProgress1(-5);
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>把数值列渲染为进度条，通过按钮调整进度并保留为单元格数据。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-refresh" aria-hidden="true"></i>调整并重绘进度</h3>
            <ol>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Button1").ClientID %>'
                        title="[进度条1]加5%">[进度条1]加5%</strong>，再点击<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Button3").ClientID %>'
                        title="[进度条1]减5%">[进度条1]减5%</strong>。<br />结果：本页脚本按按钮方向调整<strong>进度条1</strong>的值，进度宽度与文字随新值重新绘制；<strong>进度条2</strong>保留独立显示配置。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>F.progressHtml</code>（<strong>进度条列的渲染函数</strong>，位于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="表格">表格</strong>）：由单元格当前数值生成进度条
                    HTML，两列分别配置文字显示位置与高度。</li>
                <li><code>updateCellValue</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>）：按钮更新正文列中的数值，再由渲染函数生成新的进度条；不是只改图形宽度。</li>
            </ul>
        </section>
    </template>
</body>
</html>
