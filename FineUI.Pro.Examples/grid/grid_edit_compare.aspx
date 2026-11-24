<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_edit_compare.aspx.cs"
    Inherits="FineUI.Pro.Examples.grid.grid_edit_compare" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
    <style>
        .success {
            color: Green;
        }

        .error {
            color: Red;
        }

    </style>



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
                <f:RenderField ColumnID="Group" HeaderText="分组一" DataField="Group" RendererFunction="renderInput1" />
                <f:RenderField HeaderText="分组二" RendererFunction="renderInput2" />
                <f:RenderField HeaderText="比较结果" Width="150px" RendererFunction="renderComparison3" />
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
            return createGridTextInput(value, params, {
                id: 'tbxGroup1',
                cssClass: 'group1',
                width: '60px'
            });
        }

        function renderInput2(value, params) {
            params.grid = this;
            return createGridTextInput(value, params, {
                id: 'tbxGroup2',
                cssClass: 'group2',
                width: '60px',
                tabIndex: params.rowIndex + 100
            });
        }

        function renderComparison3(value, params) {
            const label = document.createElement('span');
            label.className = 'result';
            return label;
        }

    </script>
    <script type="text/javascript">
        var gridClientID = '<%= Grid1.ClientID %>';
        var inputselector = '.f-grid-cell input';


        function registerEnterEvent() {
            var grid = F(gridClientID);

            grid.el.on('keypress', inputselector, function(event) {
                var input = this;
                if (event.keyCode === F.KEY.ENTER) {
                    var inputCls = input?.classList.contains('group1') ? 'group1' : 'group2';
                    var nextRow = input?.parentElement?.closest('.f-grid-row')?.nextElementSibling;
                    if (nextRow) {
                        nextRow.querySelector(inputselector + '.' + inputCls)?.select();
                    }
                }
            });
        }

        function doCompare(inputNode) {


            var row = inputNode?.parentElement?.closest('.f-grid-row');
            var num1 = row.querySelector(inputselector + '.group1')?.value;
            var num2 = row.querySelector(inputselector + '.group2')?.value;

            var resultNode = Array.from(row.querySelectorAll('.f-grid-cell span.result'));
            resultNode.forEach(element => element.classList.remove('success', 'error'));

            if (num1 == num2) {
                resultNode.forEach(element => element.classList.add('success'));
                resultNode.forEach(element => element.textContent = '两组录入一致');
            } else {
                resultNode.forEach(element => element.classList.add('error'));
                resultNode.forEach(element => element.textContent = '两组录入不一致！');
            }

        }

        function registerCompareEvent() {
            var grid = F(gridClientID);

            grid.el.on('input', inputselector, function(event) {
                doCompare(this);
            });



        }

        F.ready(function() {
            registerEnterEvent();
            registerCompareEvent();
        });

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>比较同一行两次输入是否一致，在本行显示比较结果。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>逐行核对两次录入</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>同一行的<strong>分组一</strong>和<strong>分组二</strong>都输入<code>123</code>。<br />结果：<strong><strong>比较结果</strong></strong>显示两组录入一致；再把其中一项改成
                    456，结果立即变为两组录入不一致。</li>
                <li>在其中一列输入框按 Enter 或 Tab。<br />结果：继续在同列其他行中录入；Enter 的移动由页面脚本处理，Tab 顺序通过输入框的 tabIndex 安排。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>input / tabIndex</code>（<strong>行内输入与页面脚本</strong>，位于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格">表格</strong>）：输入事件比较本行两项文本，不比较不同记录；<strong>分组二</strong>使用单独的 Tab 顺序。</li>
            </ul>
        </section>
    </template>
</body>
</html>
