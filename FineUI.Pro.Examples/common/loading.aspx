<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="loading.aspx.cs" Inherits="FineUI.Pro.Examples.common.loading" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
    <style type="text/css">
        body.f-body {
            padding: 10px;
        }

        ul.loading {
            list-style-type: none;
            padding: 0;
            margin: 0;
        }

        ul.loading li {
            display: inline-block;
            margin: 5px;
            text-align: center;
            border-style: solid;
            border-width: 0;
            padding: 11px 6px;
            width: 150px;
            cursor: pointer;
        }

        ul.loading li:hover,
        ul.loading li.active {
            border-width: 3px;
            padding: 8px 3px;
        }

        ul.loading li .title {
            margin-top: 10px;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server"></f:PageManager>
        <asp:Literal EnableViewState="false" runat="server" ID="litIcons"></asp:Literal>
        <p>这些 GIF 供维护旧页面时查阅。新页面使用 <code>LoadingCSSNumber</code> 选择 1～6 号 CSS 加载动画。</p>
    </form>

    <script>
        F.ready(function() {
            // 选择主题窗口
            document.querySelectorAll('ul.loading li').forEach(element => {
                element.addEventListener('click', function() {
                    var loadingNumber = this.querySelector('.title').textContent;

                    // 禁用页面加载动画（CSS） + 启用GIF加载动画
                    F.removeCookie('Loading_CSS');
                    F.cookie('Loading', loadingNumber, {
                        expires: 100 // 单位：天
                    });

                    top.window.location.reload();
                });
            });


            // 初始化
            var loadingNumber = F.cookie('Loading');
            if (!loadingNumber) {
                loadingNumber = '1';
            }
            document.querySelectorAll('ul.loading li').forEach(element => {
                var cnode = element;
                if (Array.from(cnode.querySelectorAll('.title')).map(element => element.textContent).join('') === loadingNumber) {
                    cnode.classList.add('active');
                } else {
                    cnode.classList.remove('active');
                }
            });
        });

    </script>

</body>
</html>
