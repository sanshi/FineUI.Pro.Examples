<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="droprestrictions.aspx.cs" Inherits="FineUI.Pro.Examples.treemove.Rules" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>限制拖动范围</title>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Tree ID="Tree1" IsFluid="true" ShowHeader="true" Title="地区目录" EnableCheckBox="true" EnableNodeMove="true" runat="server">
            <Nodes>
                <f:TreeNode NodeID="china" Text="中国" Expanded="true">
                    <f:TreeNode NodeID="henan" Text="河南省" Expanded="true">
                        <f:TreeNode NodeID="zhumadian" Text="驻马店市" />
                        <f:TreeNode NodeID="luohe" Text="漯河市" />
                    </f:TreeNode>
                    <f:TreeNode NodeID="anhui" Text="安徽省" Expanded="true">
                        <f:TreeNode NodeID="hefei" Text="合肥市" Expanded="true">
                            <f:TreeNode NodeID="golden" Text="金色池塘小区" />
                        </f:TreeNode>
                    </f:TreeNode>
                </f:TreeNode>
            </Nodes>
            <Listeners>
                <f:Listener Event="beforenodemove" Handler="onBeforeNodeMove" />
            </Listeners>
        </f:Tree>
    </form>
    <script>
        function onBeforeNodeMove(event, id, targetId, position, oldParentId, newParentId) {
            return id !== 'zhumadian' && oldParentId === newParentId;
        }
    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>保护指定节点，并限制用户只能在同一个父节点中排序。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>尝试允许和禁止的落点</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control='<%= Tree1.ClientID %>' title="地区目录">地区目录</strong>中将漯河市拖到驻马店市之前。<br />结果：漯河市排在本组最前面。</li>
                <li>将漯河市拖到安徽省的中央时，目标不给出有效落点；驻马店市也不能作为拖动源。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>EnableNodeMove</code>（<strong class="example-control-reference" data-example-control='<%= Tree1.ClientID %>' title="地区目录">地区目录</strong>）：初始为 <code>true</code>，允许从节点手柄开始拖动。</li>
                <li><code>beforenodemove</code>（<strong class="example-control-reference" data-example-control='<%= Tree1.ClientID %>' title="地区目录">地区目录</strong>）：目标预览与松手确认时按父节点和源 ID 判断能否移动。</li>
            </ul>
        </section>
    </template>
</body>
</html>
