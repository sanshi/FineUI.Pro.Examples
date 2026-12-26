<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grid_fillhandle.aspx.cs"
    Inherits="FineUI.Pro.Examples.gridclipboard.grid_fillhandle" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="sourcefiles" content="~/gridclipboard/FillScheduleData.cs" />
    <title>拖动填充柄</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" Title="客服排班" IsFluid="true" ShowBorder="true" ShowHeader="true" DataIDField="Id" runat="server" AllowCellEditing="true"
            ClicksToEdit="2" EnableCellSelection="true" CellSelectionMode="Range" EnableRowSelection="false" EnableCellFillHandle="true">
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
        <f:Button ID="btnUndoFill" Text="撤销填充" ClickHandler="onUndoFillClick" CssClass="marginr" runat="server" />
        <f:Button ID="btnRedoFill" Text="重做填充" ClickHandler="onRedoFillClick" runat="server" />
    </form>
    <script>
        const Grid1ClientID = '<%= Grid1.ClientID %>';

        function onUndoFillClick(event) {
            F(Grid1ClientID).undoCellPaste();
        }

        function onRedoFillClick(event) {
            F(Grid1ClientID).redoCellPaste();
        }

    </script>

    <template id="example-description">
        <section aria-label="页面描述">
            <p>拖动选区右下角的填充柄，用已有两天的班次和计划单量循环补齐一周排班，再整批撤销或重做。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>用两天排班补齐四天</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>' title="客服排班">客服排班</strong>单击周一的班次“早班”，按住 Shift
                    单击周二的计划单量 <code>20</code>。<br />结果：选中两行两列，周二计划单量格的右下角出现填充柄。</li>
                <li>拖住填充柄，向下移到周六的计划单量。<br />结果：拖动时显示目标预览，周三至周六仍保留“待安排”和 0。</li>
                <li>松开鼠标。<br />结果：周三和周五填为“早班”和 10，周四和周六填为“晚班”和 20。数字也按来源循环。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-refresh" aria-hidden="true"></i>撤销与重做整次填充</h3>
            <ol>
                <li>点击<strong class="example-control-reference" data-example-control='<%= btnUndoFill.ClientID %>'
                        title="撤销填充">撤销填充</strong>。<br />结果：周三至周六一起恢复“待安排”和 0，周一和周二保持原值。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= btnRedoFill.ClientID %>'
                        title="重做填充">重做填充</strong>。<br />结果：四天排班重新填入。拖动、撤销和重做均在浏览器内完成。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableCellFillHandle</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="客服排班">客服排班</strong>）：初始为 <code>true</code>，在单个连续选区的右下角显示填充柄。</li>
                <li><code>CellSelectionMode</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="客服排班">客服排班</strong>）：初始为 <code>Range</code>，将框选的两行两列作为循环来源。</li>
                <li><code>AllowCellEditing</code>（<strong class="example-control-reference" data-example-control='<%= Grid1.ClientID %>'
                        title="客服排班">客服排班</strong>）：初始为 <code>true</code>，允许把班次和计划单量写入目标格。</li>
            </ul>
        </section>
    </template>
</body>
</html>
