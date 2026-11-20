<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="webuploader.aspx.cs" Inherits="FineUI.Pro.Examples.thirdparty.webuploader" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <%-- 第三方插件需要完整 jQuery，在 FineUI 运行时之前加载。 --%>
    <asp:PlaceHolder runat="server">
        <script src="<%= PageContext.ResolveUrl("~/res/third-party/jquery/jquery.min.js") %>">
        </script>
    </asp:PlaceHolder>
    <title></title>
    <meta name="sourcefiles" content="~/third-party/webuploader/fileupload.ashx;~/common/Download.ashx" />
    <style>
        .webuploader-element-invisible {
            position: absolute !important;
            clip: rect(1px, 1px, 1px, 1px);
        }

        .webuploader-pick-disable {
            opacity: 0.6;
            pointer-events: none;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Grid ID="Grid1" IsFluid="true" runat="server" ShowHeader="true" ShowBorder="true" Title="文件上传" Height="350px" EnableCollapse="false"
            EnableCheckBoxSelect="false" EmptyText="尚未上传文件" DataIDField="id" OnRowCommand="Grid1_RowCommand">
            <Toolbars>
                <f:Toolbar runat="server">
                    <Items>
                        <%-- 禁用按钮：CssClass="webuploader-pick-disable" --%>
                        <f:Button ID="btnSelectFiles" Text="选择文件上传" IconFont="_Plus" runat="server">
                        </f:Button>
                        <f:ToolbarSeparator runat="server"></f:ToolbarSeparator>
                        <f:Button ID="btnDelete" Text="删除选中文件" IconFont="_Close" runat="server" ClickHandler="onDeleteButtonClick"></f:Button>
                    </Items>
                </f:Toolbar>
            </Toolbars>
            <Columns>
                <f:RenderField ColumnID="FileName" DataField="name" HeaderText="文件名" ExpandUnusedSpace="true" MinWidth="150px" />
                <f:RenderField ColumnID="FileType" DataField="type" HeaderText="类型" />
                <f:RenderField ColumnID="FileSize" DataField="size" HeaderText="大小" Renderer="FileSize" />
                <f:RenderField ColumnID="FileStatus" DataField="status" NullDisplayText="已完成" HeaderText="状态" />
                <f:RenderField ColumnID="Delete">
                    <Commands>
                        <f:Command ConfirmText="你确定要删除这个文件吗？" ConfirmTarget="Top" CommandName="Delete" IconUrl="~/res/icon/delete.png" />
                    </Commands>
                </f:RenderField>
            </Columns>
        </f:Grid>
        <br />
        <br />
        注：由于第三方组件WebUploader限制，本示例支持的浏览器版本为：Chrome、Firefox、Safari、IE10+ 。
    </form>
    <script src="<%= PageContext.ResolveUrl("~/res/third-party/webuploader/webuploader.nolog.js") %>" type="text/javascript">
    </script>
    <script type="text/javascript">
        // 选中行数只有浏览器知道，所以在这里拼；<b> 是我们自己写的可信 HTML，用 F.rawHtml 原样输出。
        // 客户端已经拿着选中行的标识，用自定义回发直接送到服务端，不必让服务端再从回发状态里反推。
        // （确认框是异步的，没法在这个函数里等用户点完，所以先 return false，点确定后由 ok 回调发起回发。
        //   自定义回发不带表单验证、回发前禁用按钮这些按钮内置回发才有的特性，需要的话在这里自己写。）
        function onDeleteButtonClick(event) {
            var grid = F(gridClientID);
            if (!grid.hasSelection()) {
                F.alert('请至少选择一项！');
                return false;
            }

            var selectedRows = grid.getSelectedRows();
            F.confirm({
                message: F.rawHtml('你确定要删除选中的&nbsp;<b>' + selectedRows.length + '</b>&nbsp;个文件吗？'),
                messageIcon: 'warning',
                ok: function() {
                    F.customEvent('Grid1_DeleteRows', {
                        selectedRows: selectedRows
                    });
                }
            });
            return false;
        }

        // 控件都在命名容器里，客户端 id 带前缀，必须由服务端输出 ClientID，不能写字面 id
        var btnDeleteClientID = '<%= btnDelete.ClientID %>';
        var btnSelectFilesClientID = '<%= btnSelectFiles.ClientID %>';
        var gridClientID = '<%= Grid1.ClientID %>';

        var BASE_URL = '<%= PageContext.ResolveUrl("~/") %>';
        var SERVER_URL = BASE_URL + 'third-party/webuploader/fileupload.ashx?handler=Process';

        F.ready(function() {
            var grid1 = F(gridClientID);

            var uploader = WebUploader.create({

                // swf文件路径
                runtimeOrder: 'html5',

                // 文件接收服务端。
                server: SERVER_URL,

                // 选择文件的按钮。可选。
                // 内部根据当前运行是创建，可能是input元素，也可能是flash.
                pick: '#' + btnSelectFilesClientID,

                // 不压缩image, 默认如果是jpeg，文件上传前会压缩一把再上传！
                resize: false,

                // 自动上传
                auto: true,

                // 文件上传参数表，用来标记文件的所有者（如果是一篇文章的附件，就是文章的ID）
                formData: {
                    owner: 'webuploader.webuploader'
                },

                // 单个文件大小限制（单位：byte），这里限制为 100M
                fileSingleSizeLimit: 100 * 1024 * 1024

            });

            // 一次添加多个文件会导致多次表格布局，从而影响性能（在 filesQueued 中一次性添加）
            //// 当文件被加入队列以后触发
            //uploader.on('fileQueued', function (file) {
            //    grid1.addNewRecord(file.id, {
            //        'FileName': file.name,
            //        'FileType': file.ext,
            //        'FileSize': file.size,
            //        'FileStatus': '等待上传'
            //    }, true);
            //});

            // 当一批文件添加进队列以后触发
            uploader.on('filesQueued', function(files) {
                var records = [];
                (files || []).forEach(function(file, index) {
                    records.push({
                        id: file.id,
                        values: {
                            'FileName': file.name,
                            'FileType': file.ext,
                            'FileSize': file.size,
                            'FileStatus': '等待上传'
                        }
                    });
                });
                grid1.addNewRecords(records, true);
            });

            uploader.on('uploadProgress', function(file, percentage) {
                var cellEl = grid1.getCellEl(file.id, 'FileStatus').find('.f-grid-cell-text');

                var barEl = cellEl.find('.f-progressbar-value');

                // 避免重复创建
                if (!barEl.length) {
                    cellEl.html('<div class="f-progressbar f-widget-content" style="height:12px;">' +
                        '<div class="f-progressbar-value f-widget-header" style="width:0%">' +
                        '</div></div>');
                    barEl = cellEl.find('.f-progressbar-value');
                }

                barEl.css('width', percentage * 100 + '%');
            });

            uploader.on('uploadSuccess', function(file) {
                var cellEl = grid1.getCellEl(file.id, 'FileStatus').find('.f-grid-cell-text');
                cellEl.text('上传成功');
            });

            uploader.on('uploadError', function(file) {
                var cellEl = grid1.getCellEl(file.id, 'FileStatus').find('.f-grid-cell-text');
                cellEl.text('上传出错');
            });

            // 不管上传成功还是失败，都会触发 uploadComplete 事件
            uploader.on('uploadComplete', function(file) {
                uploader.removeFile(file, true);
            });

            // 当开始上传流程时触发
            uploader.on('startUpload', function() {
                // 禁用删除按钮
                F(btnDeleteClientID).disable();
            });

            // 当所有文件上传结束时触发
            uploader.on('uploadFinished', function() {
                // 启用删除按钮
                F(btnDeleteClientID).enable();

                // 回发页面，重新绑定表格数据
                F.customEvent('Grid1_Rebind');
            });

            // 动态更新 formData 的值
            uploader.on('uploadBeforeSend', function(obj, data, headers) {
                data.param1 = new Date().getTime();
            });

            uploader.on('error', function(type, arg, file) {
                if (type === 'F_EXCEED_SIZE') {
                    F.alert('文件[' + file.name + ']大小超出限制值（' + F.format.fileSize(arg) + '）');
                } else if (type === 'Q_TYPE_DENIED') {
                    // 这个类型有两种成因：空文件、扩展名不在 accept 白名单里。
                    // 注意它派发时第二个参数就是 file 本身（不是大小上限），别照上面那条的签名去取。
                    F.alert(arg.size ?
                        '文件[' + arg.name + ']的类型不允许上传。' :
                        '文件[' + arg.name + ']是空文件，无法上传。');
                }
            });
        });

    </script>
    <template id="example-description">
        <section aria-label="页面描述">
            <p>把 WebUploader 上传进度与 FineUI 表格结合，演示选文件、上传和删除。</p>
            <h3><i class="f-icon f-iconfont f-iconfont-refresh" aria-hidden="true"></i>上传与删除文件</h3>
            <ul>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("btnSelectFiles").ClientID %>'
                        title="选择文件上传">选择文件上传</strong>，选择符合限制的非空文件。<br />结果：浏览器把文件加入上传列表并显示进度；服务器接收成功后行内状态更新。</li>
                <li>点击<strong class="example-control-reference" data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("btnDelete").ClientID %>'
                        title="删除选中文件">删除选中文件</strong>。<br />结果：未选中记录时提示先选择；选中后需要确认，确认后删除对应文件记录。</li>
            </ul>
            <h3><i class="f-icon f-iconfont f-iconfont-gear" aria-hidden="true"></i>关键属性</h3>
            <ul class="example-description-properties">
                <li><code>WebUploader.create</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="文件上传">文件上传</strong>）：本页为每个上传区域建立独立实例，配置上传地址、文件类型和大小限制。</li>
                <li><code>uploadProgress / uploadSuccess</code>（<strong class="example-control-reference"
                        data-example-control='<%= FineUI.Pro.ControlUtil.FindControl("Grid1").ClientID %>'
                        title="文件上传">文件上传</strong>）：把上传进度和结果反馈到对应表格行；实际文件是否成功保存以服务器结果为准。</li>
            </ul>
        </section>
    </template>
</body>
</html>
