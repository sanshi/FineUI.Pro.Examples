<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="button_buttongroup_segmented.aspx.cs" Inherits="FineUI.Pro.Examples.button.button_buttongroup_segmented" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>按钮分组（分段显示）</title>

    <style>
        .horizontal-groups {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 24px;
        }

        /* 窄屏下每组单独横向滚动。按 Tab 切到末项时给焦点留出空间，其他组仍显示在原位。 */
        .horizontal-groups>div {
            white-space: nowrap;
            overflow-x: auto;
            scroll-padding-inline: 30%;
            margin: -4px;
            padding: 4px;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <h4>横向单选</h4>
        <div class="horizontal-groups">
            <div>
                <f:ButtonGroup ID="ButtonGroupView" runat="server" EnablePressGroup="true" DisplayType="Segmented">
                    <f:Button ID="btnList" runat="server" Text="列表" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnByOwner" runat="server" Text="按负责人分组" EnablePress="true" />
                    <f:Button ID="btnCards" runat="server" Text="卡片" EnablePress="true" />
                    <f:Button ID="btnTimeline" runat="server" Text="时间轴" EnablePress="true" />
                    <f:Button ID="btnCalendar" runat="server" Text="日历" EnablePress="true" />
                </f:ButtonGroup>
            </div>

            <div>
                <f:ButtonGroup ID="ButtonGroupNavigation" runat="server" EnablePressGroup="true" DisplayType="Segmented">
                    <f:Button ID="btnHome" runat="server" Text="首页" IconFont="_Home" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnMail" runat="server" Text="邮件" Icon="Email" EnablePress="true" />
                    <f:Button ID="btnFavorites" runat="server" Text="我的收藏" Icon="Star" EnablePress="true" />
                    <f:Button ID="btnRecent" runat="server" Text="最近访问" IconFont="History" EnablePress="true" />
                </f:ButtonGroup>
            </div>

            <div>
                <f:ButtonGroup ID="ButtonGroupAlignment" runat="server" EnablePressGroup="true" DisplayType="Segmented">
                    <f:Button ID="btnAlignLeft" runat="server" IconFont="AlignLeft" ToolTip="左对齐" ToolTipType="Title" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnAlignCenter" runat="server" IconFont="AlignCenter" ToolTip="居中对齐" ToolTipType="Title" EnablePress="true" />
                    <f:Button ID="btnAlignRight" runat="server" IconFont="AlignRight" ToolTip="右对齐" ToolTipType="Title" EnablePress="true" />
                </f:ButtonGroup>
            </div>
        </div>

        <h4>横向多选</h4>
        <div class="horizontal-groups">
            <div>
                <f:ButtonGroup ID="ButtonGroupStatus" runat="server" EnablePressGroup="true" DisplayType="Segmented" AllowMultiPress="true"
                    AllowNonePress="true">
                    <f:Button ID="btnUnpaid" runat="server" Text="待付款" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnReady" runat="server" Text="待发货" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnShipped" runat="server" Text="已发货" EnablePress="true" />
                    <f:Button ID="btnCompleted" runat="server" Text="已完成" EnablePress="true" />
                </f:ButtonGroup>
            </div>

            <div>
                <f:ButtonGroup ID="ButtonGroupMedia" runat="server" EnablePressGroup="true" DisplayType="Segmented" AllowMultiPress="true"
                    AllowNonePress="true">
                    <f:Button ID="btnPhotos" runat="server" Text="照片" IconFont="_Camera" IconAlign="Top" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnVideos" runat="server" Text="视频" IconFont="VideoCamera" IconAlign="Top" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnMusic" runat="server" Text="音乐" IconFont="Music" IconAlign="Top" EnablePress="true" />
                    <f:Button ID="btnDocuments" runat="server" Text="文档" IconFont="FileTextO" IconAlign="Top" EnablePress="true" />
                </f:ButtonGroup>
            </div>

            <div>
                <f:ButtonGroup ID="ButtonGroupFormat" runat="server" EnablePressGroup="true" DisplayType="Segmented" AllowMultiPress="true"
                    AllowNonePress="true">
                    <f:Button ID="btnBold" runat="server" IconFont="Bold" ToolTip="加粗" ToolTipType="Title" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnItalic" runat="server" IconFont="Italic" ToolTip="斜体" ToolTipType="Title" EnablePress="true" Pressed="true" />
                    <f:Button ID="btnUnderline" runat="server" IconFont="Underline" ToolTip="下划线" ToolTipType="Title" EnablePress="true" />
                    <f:Button ID="btnStrikethrough" runat="server" IconFont="Strikethrough" ToolTip="删除线" ToolTipType="Title" EnablePress="true" />
                </f:ButtonGroup>
            </div>
        </div>

        <h4>纵向单选</h4>
        <div style="display: flex; flex-wrap: wrap; align-items: flex-start; gap: 24px;">
            <f:ButtonGroup ID="ButtonGroupVerticalView" runat="server" EnablePressGroup="true" DisplayType="Segmented" Vertical="true">
                <f:Button ID="btnVerticalList" runat="server" Text="列表" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalByOwner" runat="server" Text="按负责人分组" EnablePress="true" />
                <f:Button ID="btnVerticalCards" runat="server" Text="卡片" EnablePress="true" />
                <f:Button ID="btnVerticalTimeline" runat="server" Text="时间轴" EnablePress="true" />
                <f:Button ID="btnVerticalCalendar" runat="server" Text="日历" EnablePress="true" />
            </f:ButtonGroup>

            <f:ButtonGroup ID="ButtonGroupVerticalNavigation" runat="server" EnablePressGroup="true" DisplayType="Segmented" Vertical="true">
                <f:Button ID="btnVerticalHome" runat="server" Text="首页" IconFont="_Home" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalMail" runat="server" Text="邮件" Icon="Email" EnablePress="true" />
                <f:Button ID="btnVerticalFavorites" runat="server" Text="我的收藏" Icon="Star" EnablePress="true" />
                <f:Button ID="btnVerticalRecent" runat="server" Text="最近访问" IconFont="History" EnablePress="true" />
            </f:ButtonGroup>

            <f:ButtonGroup ID="ButtonGroupVerticalAlignment" runat="server" EnablePressGroup="true" DisplayType="Segmented" Vertical="true">
                <f:Button ID="btnVerticalAlignLeft" runat="server" IconFont="AlignLeft" ToolTip="左对齐" ToolTipType="Title" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalAlignCenter" runat="server" IconFont="AlignCenter" ToolTip="居中对齐" ToolTipType="Title" EnablePress="true" />
                <f:Button ID="btnVerticalAlignRight" runat="server" IconFont="AlignRight" ToolTip="右对齐" ToolTipType="Title" EnablePress="true" />
            </f:ButtonGroup>
        </div>

        <h4>纵向多选</h4>
        <div style="display: flex; flex-wrap: wrap; align-items: flex-start; gap: 24px;">
            <f:ButtonGroup ID="ButtonGroupVerticalStatus" runat="server" EnablePressGroup="true" DisplayType="Segmented" Vertical="true" AllowMultiPress="true"
                AllowNonePress="true">
                <f:Button ID="btnVerticalUnpaid" runat="server" Text="待付款" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalReady" runat="server" Text="待发货" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalShipped" runat="server" Text="已发货" EnablePress="true" />
                <f:Button ID="btnVerticalCompleted" runat="server" Text="已完成" EnablePress="true" />
            </f:ButtonGroup>

            <f:ButtonGroup ID="ButtonGroupVerticalMedia" runat="server" EnablePressGroup="true" DisplayType="Segmented" Vertical="true" AllowMultiPress="true"
                AllowNonePress="true">
                <f:Button ID="btnVerticalPhotos" runat="server" Text="照片" IconFont="_Camera" IconAlign="Right" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalVideos" runat="server" Text="视频" IconFont="VideoCamera" IconAlign="Right" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalMusic" runat="server" Text="音乐" IconFont="Music" IconAlign="Right" EnablePress="true" />
                <f:Button ID="btnVerticalDocuments" runat="server" Text="文档" IconFont="FileTextO" IconAlign="Right" EnablePress="true" />
            </f:ButtonGroup>

            <f:ButtonGroup ID="ButtonGroupVerticalFormat" runat="server" EnablePressGroup="true" DisplayType="Segmented" Vertical="true" AllowMultiPress="true"
                AllowNonePress="true">
                <f:Button ID="btnVerticalBold" runat="server" IconFont="Bold" ToolTip="加粗" ToolTipType="Title" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalItalic" runat="server" IconFont="Italic" ToolTip="斜体" ToolTipType="Title" EnablePress="true" Pressed="true" />
                <f:Button ID="btnVerticalUnderline" runat="server" IconFont="Underline" ToolTip="下划线" ToolTipType="Title" EnablePress="true" />
                <f:Button ID="btnVerticalStrikethrough" runat="server" IconFont="Strikethrough" ToolTip="删除线" ToolTipType="Title" EnablePress="true" />
            </f:ButtonGroup>
        </div>
    </form>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>演示分段式按钮在不同宽度的选项之间切换时，选中底色如何随文字宽度伸缩，以及多选时如何独立填色。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-layout" aria-hidden="true"></i>切换单选项</h3>
            <ul>
                <li>在<strong class="example-control-reference" data-example-control="<%= ButtonGroupView.ClientID %>"
                        title="横向单选（纯文字）按钮组">横向单选（纯文字）</strong>中依次点击按负责人分组、卡片。<br />结果：底色从列表移到按负责人分组时变宽，移到卡片时收窄。社区版和企业版都支持底色在滑动时同步伸缩，无需开启全局动画。系统要求减少动态效果或浏览器不支持时，直接显示选中结果。
                </li>
                <li>在<strong class="example-control-reference" data-example-control="<%= ButtonGroupNavigation.ClientID %>"
                        title="横向单选（图文）按钮组">横向单选（图文）</strong>中先点击邮件，再点击我的收藏，高亮从信封和邮件文字移到星形图标和我的收藏文字。</li>
                <li>将鼠标移到<strong class="example-control-reference" data-example-control="<%= ButtonGroupAlignment.ClientID %>"
                        title="横向单选（仅图标）按钮组">横向单选（仅图标）</strong>的中间按钮上，提示居中对齐。点击后，左对齐取消按下。在<strong class="example-control-reference"
                        data-example-control="<%= ButtonGroupVerticalAlignment.ClientID %>" title="纵向单选（仅图标）按钮组">纵向单选（仅图标）</strong>中选择右对齐，两组互不影响。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-check" aria-hidden="true"></i>选择多个状态</h3>
            <ol>
                <li>在<strong class="example-control-reference" data-example-control="<%= ButtonGroupStatus.ClientID %>"
                        title="横向多选（纯文字）按钮组">横向多选（纯文字）</strong>中点击已发货，前三个状态同时按下，已完成保持未选中。每一段单独填色，底色不滑动。</li>
                <li>点击待发货，只有待付款和已发货保持按下。</li>
                <li>依次点击待付款和已发货，取消全部选择。</li>
            </ol>
            <h3><i class="f-icon f-iconfont f-iconfont-edit" aria-hidden="true"></i>组合图标按钮</h3>
            <ul>
                <li>在<strong class="example-control-reference" data-example-control="<%= ButtonGroupMedia.ClientID %>"
                        title="横向多选（图文）按钮组">横向多选（图文）</strong>中点击音乐，照片、视频和音乐同时按下，文档保持未选中。横向组的图标在文字上方，<strong class="example-control-reference"
                        data-example-control="<%= ButtonGroupVerticalMedia.ClientID %>" title="纵向多选（图文）按钮组">纵向多选（图文）</strong>的图标在文字右侧。</li>
                <li>在<strong class="example-control-reference" data-example-control="<%= ButtonGroupFormat.ClientID %>"
                        title="横向多选（仅图标）按钮组">横向多选（仅图标）</strong>中点击下划线，再点击斜体，只有加粗和下划线保持按下。在<strong class="example-control-reference"
                        data-example-control="<%= ButtonGroupVerticalFormat.ClientID %>" title="纵向多选（仅图标）按钮组">纵向多选（仅图标）</strong>中可独立组合这些格式。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>DisplayType</code>（全部按钮组，如<strong class="example-control-reference" data-example-control="<%= ButtonGroupView.ClientID %>"
                        title="横向单选（纯文字）按钮组">横向单选（纯文字）</strong>）：设为 <code>Segmented</code>，让按下项在组内显示独立的圆角底色。</li>
                <li><code>Vertical</code>（纵向按钮组，如<strong class="example-control-reference" data-example-control="<%= ButtonGroupVerticalNavigation.ClientID %>"
                        title="纵向单选（图文）按钮组">纵向单选（图文）</strong>）：设为 <code>true</code>，让按钮从上到下排列。</li>
                <li><code>EnablePressGroup</code>（全部按钮组，如<strong class="example-control-reference" data-example-control="<%= ButtonGroupView.ClientID %>"
                        title="横向单选（纯文字）按钮组">横向单选（纯文字）</strong>）：设为 <code>true</code>，在组内管理可按下按钮的选择。</li>
                <li><code>AllowMultiPress</code>（多选按钮组，如<strong class="example-control-reference" data-example-control="<%= ButtonGroupStatus.ClientID %>"
                        title="横向多选（纯文字）按钮组">横向多选（纯文字）</strong>）：设为 <code>true</code>，允许多项同时按下。</li>
                <li><code>AllowNonePress</code>（多选按钮组，如<strong class="example-control-reference"
                        data-example-control="<%= ButtonGroupVerticalStatus.ClientID %>" title="纵向多选（纯文字）按钮组">纵向多选（纯文字）</strong>）：设为
                    <code>true</code>，允许取消最后一个已按下的选项。
                </li>
                <li><code>IconAlign</code>（<strong class="example-control-reference" data-example-control="<%= ButtonGroupVerticalMedia.ClientID %>"
                        title="纵向多选（图文）按钮组">纵向多选（图文）</strong>中的按钮）：设为 <code>Right</code>，在文字右侧显示图标。</li>
                <li><code>ToolTip</code>（<strong class="example-control-reference" data-example-control="<%= ButtonGroupFormat.ClientID %>"
                        title="横向多选（仅图标）按钮组">横向多选（仅图标）</strong>中的按钮）：为仅图标按钮提供加粗、斜体、下划线和删除线提示。</li>
            </ul>
        </section>
    </template>
</body>
</html>
