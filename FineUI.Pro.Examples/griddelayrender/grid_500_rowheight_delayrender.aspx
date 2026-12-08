<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_500_rowheight_delayrender.aspx.cs"
    Inherits="FineUI.Pro.Examples.gridrowheight.grid_500_rowheight_delayrender" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>500行（行高固定，延迟渲染）</title>


</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" Height="500px" ShowBorder="true" ShowHeader="true" Title="500行（行高固定，延迟渲染）" EnableCollapse="false"
            runat="server" EnableCheckBoxSelect="true" FixedRowHeight="true" EnableDelayRender="true">
            <Columns>
                <f:RowNumberField Width="100px" />
                <f:RenderField DataField="ID" HeaderText="标识" />
                <f:RenderField Width="150px" DataField="Name" HeaderText="姓名" />
                <f:RenderField ColumnID="Gender" HeaderText="性别" DataField="Gender" RendererFunction="renderGender" />
                <f:RenderField DataField="EntranceYear" HeaderText="入学年份" />
                <f:RenderCheckField RenderAsStaticField="true" DataField="AtSchool" HeaderText="是否在校" />
                <f:RenderField ColumnID="Major" Width="150px" HeaderText="所学专业" DataField="Major" RendererFunction="renderMajor" />
                <f:RenderField ColumnID="Group" HeaderText="分组" DataField="Group" RendererFunction="renderGroup" />
                <f:RenderField Width="300px" DataField="GUID" HeaderText="GUID" />
                <f:RenderField ColumnID="Hobby" Width="200px" HeaderText="爱好" DataField="Hobby" RendererFunction="renderHobbies1" />
                <f:RenderField DataField="EntranceDate" HeaderText="入学时间" />
                <f:RenderField DataField="ChineseScore" HeaderText="语文成绩" />
                <f:RenderField DataField="MathScore" HeaderText="数学成绩" />
                <f:RenderField DataField="TotalScore" HeaderText="总成绩" />
                <f:RenderField DataField="ShenGao" HeaderText="身高" />
                <f:RenderField DataField="TiZhong" HeaderText="体重" />
                <f:RenderField DataField="XueYaDi" HeaderText="血压（低）" />
                <f:RenderField DataField="XueYaGao" HeaderText="血压（高）" />
                <f:RenderField DataField="ShiLiZuo" HeaderText="视力（左）" />
                <f:RenderField DataField="ShiLiYou" HeaderText="视力（右）" />
                <f:RenderField Width="150px" DataField="ShiLiZuoJiaoZhen" HeaderText="矫正视力（左）" />
                <f:RenderField Width="150px" DataField="ShiLiYouJiaoZhen" HeaderText="矫正视力（右）" />
            </Columns>
            <Listeners>
                <f:Listener Event="render" Handler="onGridRender" />
            </Listeners>
        </f:Grid>
        <br />
        <br />

    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/js/grid.js") %>"></script>
    <script>
        function renderHobbies1(value, params) {
            var labels = {
                reading: '读书',
                basketball: '篮球',
                travel: '旅游',
                movie: '电影',
                music: '音乐'
            };
            return String(value || '').toLowerCase().split(',').map(function(item) {
                return labels[item] || '';
            }).filter(Boolean).join(', ');
        }

    </script>
    <script>
        // 等所有JS资源下载完毕后开始
        var __STARTTIME = new Date();

        // 表格渲染完毕后结束
        function onGridRender(event) {
            this.setTitle(this.getTitle() + ' - 渲染时间：' + ((new Date() - __STARTTIME) / 1000).toFixed(2));
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>固定行高下延后创建未进入视口的数据行，滚动时继续渲染。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>滚动时补上尚未渲染的行</h3>
            <ol>
                <li>打开<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="500行（行高固定，延迟渲染）">500行（行高固定，延迟渲染）</strong>后滚动到靠后记录，再返回顶部。<br />结果：起初使用占位区域表示尚未绘制部分，滚动时逐步补出记录；数据已加载，延迟的是行界面创建，并不是向后台分批查询。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-info" aria-hidden="true"></i>补充说明</h3>
            <ul>
                <li>启用延迟渲染的表格需满足如下条件：
                    <ul>
                        <li>每行的行高相同（FixedRowHeight=true）。</li>
                        <li>表格高度固定或者位于布局中。</li>
                    </ul>
                </li>
                <li>延迟渲染表格有一定局限性。
                    <ul>
                        <li>不支持树表格、行<strong>分组</strong>。</li>
                        <li>不支持复杂的特性（比如单元格编辑、单元格合并...）。</li>
                        <li>不支持模板列中放置输入字段（比如文本输入框、下拉列表、复选框列表...）。</li>
                    </ul>
                </li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>FixedRowHeight</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="500行（行高固定，延迟渲染）">500行（行高固定，延迟渲染）</strong>）：初始为
                    <code>true</code>，固定各行高度，便于计算可视位置。
                </li>
                <li><code>EnableDelayRender</code>（<strong>页面展示配置</strong>，位于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="500行（行高固定，延迟渲染）">500行（行高固定，延迟渲染）</strong>）：初始为
                    <code>true</code>，未进入视口的行延后创建。
                </li>
            </ul>
        </section>
    </template>
</body>
</html>
