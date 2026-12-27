<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_fillhandlesave.aspx.cs"
    Inherits="FineUI.Pro.Examples.gridclipboard.grid_fillhandlesave" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/FillScheduleData.cs" />
    <title>填充后自动保存</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="客服排班" IsFluid="true" ShowBorder="true" ShowHeader="true" DataIDField="Id" runat="server" AllowCellEditing="true"
            ClicksToEdit="2" EnableCellSelection="true" CellSelectionMode="Range" EnableRowSelection="false" EnableCellFillHandle="true"
            EnableAfterEditEvent="true" OnAfterEdit="Grid1_AfterEdit">
            <Columns>
                <f:RenderField ColumnID="Day" DataField="Day" HeaderText="日期" Width="100px" EnableColumnEdit="false" />
                <f:RenderField ColumnID="Shift" DataField="Shift" HeaderText="班次" Width="140px">
                    <Editor>
                        <f:TextBox ID="tbxShift" Required="true" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Quantity" DataField="Quantity" HeaderText="计划单量" Width="130px" FieldType="Int">
                    <Editor>
                        <f:NumberBox ID="nbxQuantity" Required="true" NoDecimal="true" MinValue="0" runat="server" />
                    </Editor>
                </f:RenderField>
                <f:RenderField ColumnID="Team" DataField="Team" HeaderText="班组" Width="130px" EnableColumnEdit="false" />
                <f:RenderField ColumnID="Channel" DataField="Channel" HeaderText="渠道" Width="155px" EnableColumnEdit="false" />
            </Columns>
        </f:Grid>
        <br />
        <f:Label ID="labResult" Text="保存结果：等待排班修改。" runat="server" />
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>一次拖动补齐四天的排班，由后台的结束编辑事件保存全部改动，刷新页面仍可查询。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>补齐排班并保存</h3>
            <ol>
                <li>首次打开时，在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="客服排班">客服排班</strong>单击周一的班次“早班”，按住 Shift
                    单击周二的计划单量 <code>20</code>。<br />结果：周一至周二的两列成为填充来源，选区右下角出现填充柄。</li>
                <li>从填充柄向下拖到周六的计划单量后松开。<br />结果：周三至周六的班次和单量按周一、周二交替填入。后台通过一次结束编辑回发取得本批八个改动，<strong class="example-control-reference"
                        data-example-control='<%= labResult.ClientID %>' title="保存结果">保存结果</strong>显示“已保存 4 天排班、8 个单元格”。</li>
                <li>刷新本页。<br />结果：表格从当前会话重新读取排班，周三、周五为“早班”和 10，周四、周六为“晚班”和 20。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableCellFillHandle</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="客服排班">客服排班</strong>）：初始为 <code>true</code>，允许把选区内的班次和单量拖动填到其他日期。</li>
                <li><code>OnAfterEdit</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="客服排班">客服排班</strong>）：连接后台的 <code>Grid1_AfterEdit</code>，每次完成填充后一次读取整批改动并保存。</li>
            </ul>
        </section>
    </template>
</body>
</html>
