<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="savenodetitles.aspx.cs" Inherits="FineUI.Pro.Examples.treeedit.Save" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>后台保存节点标题</title>
    <meta name="sourcefiles" content="~/res/js/tree-save.js;~/Code/TreeDemoState.cs" />
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Tree ID="Tree1" IsFluid="true" ShowHeader="true" Title="地区目录" EnableCheckBox="true" AllowNodeEditing="true" runat="server">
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
        </f:Tree>
        <br />
        <f:Button ID="btnSave" Text="保存修改" runat="server" ClickHandler="onSaveTreeClick" />
        <div role="status">
            <f:Label ID="labResult" EncodeText="true" runat="server" />
        </div>
    </form>
    <script src="../res/js/tree-save.js"></script>
    <script id="savedTreeState" type="application/json"><%= SavedStateJson %></script>
    <script>
        F.ready(function () {
            const tree = F('<%= Tree1.ClientID %>');
            const state = JSON.parse(document.getElementById("savedTreeState").textContent);
            window.completeTreeSave = prepareTreeSave(tree, F('<%= btnSave.ClientID %>'), F('<%= labResult.ClientID %>'), state, function (changes, version, complete) {
                F.doPostBack({
                    eventName: 'SaveTreeChanges',
                    eventArgument: { version: version },
                    error: function () {
                        complete(null);
                        return false;
                    }
                });
            });
        });
    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>在服务器会话中保存修改的节点标题，刷新后恢复。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>提交正在编辑的标题</h3>
            <ol>
                <li>双击<strong class="example-control-reference" data-example-control='<%= Tree1.ClientID %>' title="地区目录">地区目录</strong>中的合肥市，输入庐州，保持编辑器打开。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= btnSave.ClientID %>' title="保存修改">保存修改</strong>，后台读取节点 ID 和新标题。<br />结果：出现“已保存修改”后刷新，标题仍为庐州。失败时输入保留，可再次保存。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>AllowNodeEditing</code>（<strong class="example-control-reference" data-example-control='<%= Tree1.ClientID %>' title="地区目录">地区目录</strong>）：初始为 <code>true</code>，允许在节点标题原位输入文字。</li>
                <li><code>getModifiedData()</code>（<strong class="example-control-reference" data-example-control='<%= Tree1.ClientID %>' title="地区目录">地区目录</strong>）：读取相对于上次已接受状态的差异，保留未保存标记。</li>
            </ul>
        </section>
    </template>
</body>
</html>
