<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="datalist_item_renderer.aspx.cs"
    Inherits="FineUI.Pro.Examples.datalist.datalist_item_renderer" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>自定义列表项内容</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Panel ID="PanelComparison" IsFluid="true" MaxWidth="900" Layout="Block" BlockConfigSpace="12" ShowBorder="false" ShowHeader="false" runat="server">
            <Items>
                <f:Panel ID="PanelArchive" Title="逐项设置显示内容" Block="12" BlockMD="6" BodyPadding="10" runat="server">
                    <Items>
                        <f:DataList ID="DataListArchive" runat="server">
                            <Items>
                                <f:DataListItem Text="资料归档" Value="archive" Display="<strong>资料归档</strong> · 已完成<br>整理项目文档" />
                            </Items>
                        </f:DataList>
                    </Items>
                </f:Panel>
                <f:Panel ID="PanelProjects" Title="按函数显示内容" Block="12" BlockMD="6" BodyPadding="10" runat="server">
                    <Items>
                        <f:DataList ID="DataListProjects" ItemRendererFunction="renderProject" runat="server" />
                    </Items>
                </f:Panel>
            </Items>
        </f:Panel>
        <br />
        <f:Button ID="btnAppendProject" Text="追加项目" ClickHandler="onAppendProject" runat="server" />
    </form>
    <script>
        const DataListProjectsClientID = '<%= DataListProjects.ClientID %>';

        function renderProject(item) {
            const name = F.htmlEncode(item.text);
            const summary = F.htmlEncode(item.attrs['data-summary']);
            const status = F.htmlEncode(item.attrs['data-status']);
            return '<strong>' + name + '</strong> · ' + status + '<br>' + summary;
        }

        function onAppendProject(event) {
            F(DataListProjectsClientID).appendData([{
                value: 'orders',
                text: '订单复核',
                attrs: {
                    'data-summary': '核对本周发货记录',
                    'data-status': '待开始'
                }
            }]);
            this.setDisabled(true);
        }

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>两组项目列表分别演示逐项指定显示内容，以及用同一个函数显示项目名称、状态和摘要。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-check" aria-hidden="true"></i>比较两种显示方式</h3>
            <ol>
                <li><strong class="example-control-reference" data-example-control="<%= DataListArchive.ClientID %>"
                        title="逐项设置显示内容">逐项设置显示内容</strong>将<strong>资料归档</strong>加粗，下一行显示摘要“整理项目文档”。<strong class="example-control-reference"
                        data-example-control="<%= DataListProjects.ClientID %>" title="按函数显示内容">按函数显示内容</strong>的<strong>库存盘点</strong>同时显示状态“进行中”和摘要“核对仓库数量”。
                </li>
                <li>点击<strong class="example-control-reference" data-example-control="<%= btnAppendProject.ClientID %>"
                        title="追加项目">追加项目</strong>。<br />结果：浏览器在<strong class="example-control-reference"
                        data-example-control="<%= DataListProjects.ClientID %>"
                        title="按函数显示内容">按函数显示内容</strong>中追加<strong>订单复核</strong>，同一个函数显示“待开始”和“核对本周发货记录”，按钮随即禁用。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>Display</code>（<strong class="example-control-reference" data-example-control="<%= DataListArchive.ClientID %>"
                        title="逐项设置显示内容">逐项设置显示内容</strong>的资料归档项）：设置该项的 HTML 显示内容，项目文字仍为<code>资料归档</code>。</li>
                <li><code>ItemRendererFunction</code>（<strong class="example-control-reference" data-example-control="<%= DataListProjects.ClientID %>"
                        title="按函数显示内容">按函数显示内容</strong>）：初始为<code>renderProject</code>，读取项目的文字和附加字段并分行显示。</li>
            </ul>
        </section>
    </template>
</body>
</html>
