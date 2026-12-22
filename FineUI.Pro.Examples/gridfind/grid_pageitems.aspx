<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_pageitems.aspx.cs" Inherits="FineUI.Pro.Examples.gridfind.grid_pageitems" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>分页栏中的本页查找</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:HiddenField ID="hfYear" runat="server" />
        <f:Grid ID="Grid1" Title="学生资料" IsFluid="true" DataIDField="Id" AllowPaging="true" IsDatabasePaging="true" PageSize="8" runat="server"
            OnPageIndexChanged="Grid1_PageIndexChanged">
            <Toolbars>
                <f:Toolbar Position="Top" Layout="HBox" runat="server">
                    <Items>
                        <f:SimpleForm ID="FormQuery" runat="server" BoxFlex="1" MaxWidth="360px" ShowHeader="false" ShowBorder="false" Layout="HBox" BodyPadding="0"
                            BoxConfigSpace="4" RemoveFieldsMargin="true">
                            <Items>
                                <f:TextBox ID="tbxYear" runat="server" Label="入学年份" LabelWidth="76px" BoxFlex="1" EmptyText="例如 2004" />
                                <f:Button ID="btnSearch" runat="server" Text="查询" OnClick="btnSearch_Click" />
                                <f:Button ID="btnClear" runat="server" Text="清空" OnClick="btnClear_Click" />
                            </Items>
                        </f:SimpleForm>
                    </Items>
                </f:Toolbar>
            </Toolbars>
            <Columns>
                <f:RenderField ColumnID="Name" DataField="Name" HeaderText="姓名" />
                <f:RenderField ColumnID="EntranceYear" DataField="EntranceYear" HeaderText="入学年份" />
                <f:RenderField ColumnID="Major" DataField="Major" HeaderText="所学专业" />
                <f:RenderField ColumnID="ClassName" DataField="ClassName" HeaderText="班级" Width="125px" />
                <f:RenderField ColumnID="StudyStatus" DataField="StudyStatus" HeaderText="学籍状态" Width="115px" />
            </Columns>
            <PageItems>
                <f:ToolbarFill runat="server" />
                <f:GridFindBox ID="GridFindBox1" runat="server" />
            </PageItems>
        </f:Grid>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>对照翻页和按入学年份查询，核对当前页学生专业中的命中数。入学年份初始为空，首次加载全部 16 条记录中的第一页。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-search" aria-hidden="true"></i>在不同页定位物理系学生</h3>
            <ol>
                <li>在分页栏的<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("GridFindBox1").ClientID %>'
                        title="在本页查找">在本页查找</strong>中输入 <code>物理</code>。<br />结果：第一页显示 <code>0 / 0</code>。</li>
                <li>点击分页栏的下一页。第二页有三处匹配，点击下一处会从唐超跳到杨婷婷。返回第一页后显示 <code>0 / 0</code>，总数仍为 16 条。</li>
                <li>在顶部工具栏的<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("tbxYear").ClientID %>'
                        title="入学年份">入学年份</strong>输入 <code>2004</code> 并点击<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("btnSearch").ClientID %>'
                        title="查询">查询</strong>。后台按已提交的年份筛选样例数据，返回本页学生和总记录数，第一页显示唐超、杨婷婷、董国三人。查找词仍为物理，显示 <code>1 / 2</code>。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("btnClear").ClientID %>'
                        title="清空">清空</strong>，入学年份清空，表格恢复全部 16 条记录的第一页。查找词仍为物理，计数回到 <code>0 / 0</code>。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>PageSize</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>' title="学生资料">学生资料</strong>）：初始为
                    <code>8</code>，每次翻页最多加载八名学生。
                </li>
            </ul>
        </section>
    </template>
</body>
</html>
