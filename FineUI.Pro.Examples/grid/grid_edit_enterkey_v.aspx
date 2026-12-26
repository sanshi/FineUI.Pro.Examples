<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_edit_enterkey_v.aspx.cs"
    Inherits="FineUI.Pro.Examples.grid.grid_edit_enterkey_v" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>




</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" ShowBorder="true" ShowHeader="true" Title="表格" EnableCollapse="false" runat="server"
            DataKeyNames="Id,Name">
            <Columns>
                <f:RowNumberField Width="60px" EnableColumnHide="false" EnableHeaderMenu="false" ColumnID="Number" />
                <f:RenderField DataField="Name" HeaderText="姓名" />
                <f:RenderField ColumnID="Gender" HeaderText="性别" DataField="Gender" RendererFunction="renderGender" />
                <f:RenderField DataField="EntranceYear" HeaderText="入学年份" />
                <f:RenderCheckField RenderAsStaticField="true" DataField="AtSchool" HeaderText="是否在校" />
                <f:RenderField ColumnID="Major" HeaderText="所学专业" ExpandUnusedSpace="true" MinWidth="150px" DataField="Major" RendererFunction="renderMajor" />
                <f:RenderField HeaderText="语文" RendererFunction="renderInput1" />
                <f:RenderField HeaderText="数学" RendererFunction="renderInput2" />
                <f:RenderField HeaderText="英语" RendererFunction="renderInput3" />
            </Columns>
        </f:Grid>
        <br />

        <br />
        <f:Button runat="server" ID="Button1" OnClick="Button1_Click" CssClass="marginr" Text="获取用户输入的分组值">
        </f:Button>
        <f:Button ID="Button2" runat="server" Text="重新绑定表格" OnClick="Button2_Click">
        </f:Button>
        <br />
        <f:Label ID="labResult" EncodeText="false" runat="server">
        </f:Label>
        <br />
    </form>

    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid-extra.js") %>"></script>
    <script>
        function renderInput1(value, params) {
            params.grid = this;
            value = Math.floor(Math.random() * 101);
            return getGridTextInputHtml(value, params, {
                id: 'tbxYuwen',
                cssClass: 'group1',
                width: '60px',
                tabIndex: params.rowIndex + 10 + this.data.length * 0
            });
        }

        function renderInput2(value, params) {
            params.grid = this;
            value = Math.floor(Math.random() * 101);
            return getGridTextInputHtml(value, params, {
                id: 'tbxShuxue',
                cssClass: 'group2',
                width: '60px',
                tabIndex: params.rowIndex + 10 + this.data.length * 1
            });
        }

        function renderInput3(value, params) {
            params.grid = this;
            value = Math.floor(Math.random() * 101);
            return getGridTextInputHtml(value, params, {
                id: 'tbxYingyu',
                cssClass: 'group3',
                width: '60px',
                tabIndex: params.rowIndex + 10 + this.data.length * 2
            });
        }

    </script>
    <script type="text/javascript">
        var gridClientID = '<%= Grid1.ClientID %>';
        var inputselector = '.f-grid-cell input';

        function registerEnterEvent() {
            var grid = F(gridClientID);

            grid.el.on('keypress', inputselector, function(event) {
                if (event.keyCode === F.KEY.ENTER) {
                    var row = this?.parentElement?.closest('.f-grid-row');

                    var inputs = Array.from(row.querySelectorAll(inputselector));
                    // 一行中有多少个输入框
                    var inputCount = inputs.length;
                    // 当前输入框在本行中的序号（用来标示那一列）
                    var inputIndex = inputs.indexOf(this);

                    // 查找下一行
                    var nextRow = row?.nextElementSibling;
                    if (nextRow) {
                        // 选中下一行同列的的输入框
                        Array.from(nextRow.querySelectorAll(inputselector))[inputIndex]?.select();
                    } else {
                        // 如果本行是最后一行，则选择下一列第一行的输入框
                        inputIndex++;
                        if (inputIndex >= inputCount) {
                            inputIndex = 0;
                        }
                        //row.parent().find('.f-grid-row:first').find(inputselector).eq(inputIndex).select();
                        var firstRow = row.parentElement.firstElementChild;
                        if (firstRow !== row) {
                            Array.from(firstRow.querySelectorAll(inputselector))[inputIndex]?.select();
                        }
                    }
                }
            });
        }


        F.ready(function() {
            registerEnterEvent();
        });

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>用 Enter 或 Tab 按列纵向遍历成绩输入框。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>按当前页面规则移动输入位置</h3>
            <ul>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>靠前记录的<strong>语文</strong>输入框，按 Enter 或 Tab。<br />结果：先进入同列下一行，列末转到下一列第一行；目标输入框的原文字被选中。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>keypress / tabIndex</code>（<strong>行内输入与页面脚本</strong>，位于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="表格">表格</strong>）：Enter 事件由脚本安排目标输入框；Tab
                    通过各输入框的 tabIndex 按相同方向遍历。</li>
            </ul>
        </section>
    </template>
</body>
</html>
