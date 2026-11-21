<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grideditor_shengshi_textvalue.aspx.cs"
    Inherits="FineUI.Pro.Examples.grideditor.grideditor_shengshi_textvalue" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid DataIDField="Id" ID="Grid1" IsFluid="true" ShowBorder="true" ShowHeader="true" Title="表格（单击编辑）" EnableCollapse="false" runat="server"
            AllowCellEditing="true" ClicksToEdit="1">
            <Columns>
                <f:RowNumberField></f:RowNumberField>
                <f:RenderField ColumnID="Name" DataField="Name" ExpandUnusedSpace="true" MinWidth="150px" HeaderText="姓名">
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
                <f:RenderField Width="150px" ColumnID="Sheng" DataField="Sheng" HeaderText="所在省" RendererFunction="renderSheng">
                    <Editor>
                        <f:DropDownList ID="ddlSheng" Required="true" runat="server">
                        </f:DropDownList>
                    </Editor>
                </f:RenderField>
                <f:RenderField Width="150px" ColumnID="Shi" DataField="Shi" HeaderText="所在市" RendererFunction="renderShi">
                    <Editor>
                        <f:DropDownList ID="ddlShi" Required="true" runat="server">
                        </f:DropDownList>
                    </Editor>
                </f:RenderField>
            </Columns>
            <Listeners>
                <f:Listener Event="beforeedit" Handler="onGridBeforeEdit" />
                <f:Listener Event="afteredit" Handler="onGridAfterEdit" />
            </Listeners>
        </f:Grid>
        <br />
        <f:Button ID="Button2" runat="server" Text="保存数据" OnClick="Button2_Click">
        </f:Button>
        <br />
        <br />
        <f:Label ID="labResult" EncodeText="false" runat="server">
        </f:Label>
        <br />
        <br />

    </form>
    <script type="application/json" id="provinceCityData">
        <%= FineUI.Pro.Examples.ProvinceCityCountyData.ProvinceCityJson %>

    </script>
    <script>
        // 省市数据作为 JSON 放在页面中，列表保存编码，渲染时再查显示名称。
        var provinceCityData = JSON.parse(document.getElementById('provinceCityData').textContent);

        var gridClientID = '<%= Grid1.ClientID %>';
        var ddlShiClientID = '<%= ddlShi.ClientID %>';
        var ddlShengClientID = '<%= ddlSheng.ClientID %>';

        // 渲染性别单元格
        function renderGender(value) {
            return value == 1 ? '男' : '女';
        }

        // 渲染省单元格
        function renderSheng(value) {
            return getShengName(value);
        }

        // 渲染市单元格
        function renderShi(value, params) {
            var shengValue = params.rowValue['Sheng']; // 'Sheng' - ColumnID
            return getShiName(shengValue, value);
        }

        // 根据省代码获取省名称
        function getShengName(shengValue) {
            var shengName = '',
                sheng;
            if (shengValue) {
                for (var i = 0, count = provinceCityData.provinces.length; i < count; i++) {
                    sheng = provinceCityData.provinces[i];
                    if (shengValue == sheng[0]) {
                        shengName = sheng[1];
                        break;
                    }
                }
            }
            return shengName;
        }

        // 根据省代码和市代码获取市名称
        function getShiName(shengValue, shiValue) {
            var shiData = provinceCityData.cities[shengValue],
                shi, shiName = '';
            if (shiData) {
                for (var i = 0, count = shiData.length; i < count; i++) {
                    shi = shiData[i];
                    if (shiValue == shi[0]) {
                        shiName = shi[1];
                        break;
                    }
                }
            }
            return shiName;
        }

        // 页面加载完毕
        F.ready(function() {
            F(ddlShengClientID).loadData(provinceCityData.provinces);
        });

        // 单元格编辑前
        function onGridBeforeEdit(event, value, params) {
            var grid = F(gridClientID);

            if (params.columnId === 'Shi') {
                var ddlShi = F(ddlShiClientID);

                var sheng = grid.getCellValue(params.rowId, 'Sheng');

                var shidata = provinceCityData.cities[sheng];
                if (shidata) {
                    ddlShi.enable();
                    ddlShi.setEmptyText('');
                    ddlShi.loadData(shidata);
                } else {
                    ddlShi.setEmptyText('请先选择省！');
                    ddlShi.disable();
                }
            }
        }

        // 单元格编辑后
        function onGridAfterEdit(event, value, params) {
            var grid = F(gridClientID);

            if (params.columnId === 'Sheng') {
                var shidata = provinceCityData.cities[value];
                if (shidata) {
                    var shi = grid.getCellValue(params.rowId, 'Shi');
                    // 如果结束编辑时，市 不属于 当前 省，则清空 市
                    if ((shidata || []).indexOf(shi) < 0) {
                        // 对象中的键是列 ID，可用同一种写法更新一个或多个单元格。
                        // API：https://fineui.com/js/api/FineUI.Grid.html#updateCellValue
                        grid.updateCellValue(params.rowId, {
                            Shi: ''
                        });
                    }
                }
            }
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>省市单元格只保存代码，由浏览器按省市数据查找并显示对应名称。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>对照显示名称与实际代码</h3>
            <ul>
                <li>在<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格（单击编辑）">表格（单击编辑）</strong>编辑<strong>所在省</strong>与<strong><strong>所在市</strong></strong>，选择有效的省市后结束编辑。<br />结果：单元格显示省市名称，实际值仍为稳定代码；城市名称使用同一行的省代码参与查找，不把不同省的同名代码混用。
                </li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-info" aria-hidden="true"></i>补充说明</h3>
            <ul>
                <li>如果未设置省份，则<strong>所在市</strong>下拉列表禁用，并且显示提示信息 - 请先选择省！
                </li>
                <li>选择省份后，<strong>所在市</strong>下拉列表数据动态加载
                </li>
                <li>更改省份后，如果所在<strong>所在市</strong>不属于当前省份，则清空<strong>所在市</strong>
                </li>
                <li>省市单元格保存的值是代码，而非名称
                </li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>RendererFunction</code>（<strong>所在省、所在市列</strong>，位于<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="表格（单击编辑）">表格（单击编辑）</strong>）：省从省列表查名称，市按当前行省代码查对应城市列表，再用市代码查名称。</li>
            </ul>
        </section>
    </template>
</body>
</html>
