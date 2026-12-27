<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_rowsort_edit.aspx.cs" Inherits="FineUI.Pro.Examples.grid.grid_rowsort_edit" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>行拖拽（单元格编辑）</title>
    <meta name="sourcefiles" content="~/res/js/grid.js;~/Code/DataSourceUtil.cs" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" IsFluid="true" Title="学生信息" DataIDField="Id" DataTextField="Name" EnableRowMove="true" AllowCellEditing="true" ClicksToEdit="1"
            runat="server">
            <Columns>
                <f:RowNumberField ColumnID="RowNumber" />
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="姓名">
                    <Editor>
                        <f:TextBox ID="tbxName" Required="true" MaxLength="80" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Gender" HeaderText="性别" DataField="Gender" RendererFunction="renderGender" />
                <f:RenderField ColumnID="EntranceYear" DataField="EntranceYear" HeaderText="入学年份" />
                <f:RenderCheckField ColumnID="AtSchool" RenderAsStaticField="true" DataField="AtSchool" HeaderText="是否在校" />
                <f:RenderField ColumnID="Major" HeaderText="所学专业" ExpandUnusedSpace="true" MinWidth="150px" DataField="Major" RendererFunction="renderMajor" />
                <f:RenderField ColumnID="LogTime" DataField="LogTime" HeaderText="注册日期" FieldType="Date" Renderer="Date" RendererArgument="yyyy-MM-dd" />
            </Columns>
            <Listeners>
                <f:Listener Event="afteredit" Handler="onRowOrderChanged" />
                <f:Listener Event="rowmove" Handler="onRowOrderChanged" />
                <f:Listener Event="dataload" Handler="onRowOrderChanged" />
            </Listeners>
        </f:Grid>
        <br />
        <f:Button ID="btnSaveToDB" runat="server" Text="保存数据" CssClass="marginr" ClickHandler="onSaveToDBClick" />
        <f:Button ID="btnRefresh" runat="server" Text="刷新本页面（请先点击保存按钮）" ClickHandler="onRefreshClick" />

        <br />
        <f:Label ID="labResult" runat="server" />
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <script>
        const Grid1ClientID = '<%= Grid1.ClientID %>';
        const labResultClientID = '<%= labResult.ClientID %>';

        function readStudentRows(grid) {
            // 按业务主键合并已修改的姓名和原始姓名，再按当前行顺序提交，单独拖动也能保存。
            const changedNames = new Map(grid.getModifiedData().map(row => [row.id, row.values.Name]));
            return grid.data.map(row => ({
                id: row.id,
                name: changedNames.get(row.id) ?? row.text
            }));
        }

        function onRowOrderChanged(event) {
            const rowIds = this.data.map(row => row.id);
            const modifiedCount = this.getModifiedData().length;
            F(labResultClientID).setText('当前顺序：' + rowIds.join('、') + '，已修改 ' + modifiedCount + ' 行。');
        }

        function onSaveToDBClick(event) {
            // 读取当前记录的排列与字段修改，服务器按学生主键重新加载数据。
            const students = readStudentRows(F(Grid1ClientID));
            F.customEvent('Grid1_RowSortEdit', {
                students: students
            });
        }

        function onRefreshClick(event) {
            window.location.reload();
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在同一张学生表中修改姓名、调整行顺序，并一次保存这两项改动。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>修改后拖动并保存</h3>
            <ol>
                <li>单击<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="学生信息">学生信息</strong>的姓名，输入<code>张小萍</code>，直接拖动该行最左边的手柄到下一行下方。<br />结果：姓名随记录移动，修改角标仍在原学生的姓名旁。</li>
                <li>清空一个姓名，再尝试拖动手柄。<br />结果：必填校验会保留输入框和行位置；填写姓名后即可继续拖动。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= btnSaveToDB.ClientID %>'
                        title="保存数据">保存数据</strong>，再刷新页面。<br />结果：姓名和行顺序从后台会话读回。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableRowMove</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="学生信息">学生信息</strong>）：初始为 <code>true</code>，为记录显示独立的拖动手柄。</li>
                <li><code>AllowCellEditing</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="学生信息">学生信息</strong>）：初始为 <code>true</code>，允许编辑姓名，输入框使用必填校验。</li>
            </ul>
        </section>
    </template>
</body>
</html>
