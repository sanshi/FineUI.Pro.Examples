<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_edit_arrowkey.aspx.cs"
    Inherits="FineUI.Pro.Examples.grid.grid_edit_arrowkey" %>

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
                width: '60px'
            });
        }

        function renderInput2(value, params) {
            params.grid = this;
            value = Math.floor(Math.random() * 101);
            return getGridTextInputHtml(value, params, {
                id: 'tbxShuxue',
                cssClass: 'group2',
                width: '60px'
            });
        }

        function renderInput3(value, params) {
            params.grid = this;
            value = Math.floor(Math.random() * 101);
            return getGridTextInputHtml(value, params, {
                id: 'tbxYingyu',
                cssClass: 'group3',
                width: '60px'
            });
        }

    </script>
    <script type="text/javascript">
        var gridClientID = '<%= Grid1.ClientID %>';
        var inputselector = '.f-grid-cell input';

        function registerEnterEvent() {
            var grid = F(gridClientID);

            grid.el.on('keydown', inputselector, function(event) {
                var inputEl = this;

                // 约定优于配置：group1, group2, group3
                var inputRegex = /group(\d+)/.exec(inputEl?.getAttribute('class'));
                if (!inputRegex || !inputRegex.length) {
                    return;
                }
                var inputCls = inputRegex[0];
                var inputNum = parseInt(inputRegex[1], 10);


                var row = this?.parentElement?.closest('.f-grid-row');
                switch (event.keyCode) {
                    case F.KEY.UP:
                        var prevRow = row?.previousElementSibling;
                        if (prevRow) {
                            prevRow.querySelector('.' + inputCls)?.select();
                        }
                        event.preventDefault();
                        break;
                    case F.KEY.DOWN:
                        var nextRow = row?.nextElementSibling;
                        if (nextRow) {
                            nextRow.querySelector('.' + inputCls)?.select();
                        }
                        event.preventDefault();
                        break;
                    case F.KEY.LEFT:
                        inputNum--;
                        if (inputNum >= 1) {
                            row.querySelector('.group' + inputNum)?.select();
                        }
                        event.preventDefault();
                        break;
                    case F.KEY.RIGHT:
                        inputNum++;
                        if (inputNum <= 3) {
                            row.querySelector('.group' + inputNum)?.select();
                        }
                        event.preventDefault();
                        break;
                }
            });
        }


        F.ready(function() {
            registerEnterEvent();
        });

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>通过上下左右方向键在行内成绩输入框之间移动。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>按当前页面规则移动输入位置</h3>
            <ul>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>靠前记录的<strong>语文</strong>输入框，按右、下、左、上方向键。<br />结果：输入位置按按键方向移到相邻行或列；本页处理输入导航，不依赖切换 FineUI 单元格编辑器。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>keydown / preventDefault</code>（<strong>行内输入与页面脚本</strong>，位于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>）：页面自行确定目标输入框并阻止相应按键的默认行为，不以浏览器默认 Tab 顺序代替本页导航。</li>
            </ul>
        </section>
    </template>
</body>
</html>
