<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="datalist_image_title_linktopanel.aspx.cs" Inherits="FineUI.Pro.Examples.mobile.datalist.datalist_image_title_linktopanel" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
    <meta name="sourcefiles" content="~/Code/MobilePageBase.cs" />
    <%-- 将资源表达式放在独立容器内，保持 head 可追加控件，确保 FineUI 能插入公共脚本和样式。 --%>
    <asp:PlaceHolder runat="server">
        <link href="<%= PageContext.ResolveUrl("~/res/css/datalist.css") %>" rel="stylesheet" />
    </asp:PlaceHolder>
</head>
<body>
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" AutoSizePanelID="Panel1" runat="server" />
        <f:Panel ID="Panel1" ShowBorder="false" ShowHeader="false" AutoScroll="true" runat="server">
            <Toolbars>
                <f:Toolbar ID="Toolbar1" Title="列表" runat="server" HeaderStyle="true">
                </f:Toolbar>
            </Toolbars>
            <Items>
                <f:DataList runat="server" ID="DataList1" OnItemDataBound="DataList1_ItemDataBound">
                </f:DataList>
            </Items>
        </f:Panel>
        <f:Panel ID="Panel2" runat="server" ShowHeader="false" ShowBorder="false" Hidden="true" BodyPadding="10px" IsViewPort="true" Layout="Fit">
            <Toolbars>
                <f:Toolbar ID="Toolbar2" runat="server" Title="Panel2" HeaderStyle="true">
                    <Items>
                        <f:Button ID="Button4" runat="server" Text="后退" ClickHandler="onBacktoPanel1Click"></f:Button>
                    </Items>
                </f:Toolbar>
            </Toolbars>
            <Items>
                <f:Label runat="server" ID="Label2" EncodeText="false"></f:Label>
            </Items>
        </f:Panel>
    </form>
    <script>
        var panel1 = '<%= Panel1.ClientID %>';
        var dataList1 = '<%= DataList1.ClientID %>';

        var panel2 = '<%= Panel2.ClientID %>';
        var label2 = '<%= Label2.ClientID %>';
        var toolbar2 = '<%= Toolbar2.ClientID %>';


        function onBacktoPanel1Click(event) {
            F.slideRight(panel2, panel1);
        }

        F.ready(function() {

            F(dataList1).el.on('click', '.f-datalist-item-inner', function(event) {
                const item = F(dataList1).getItemData(this.closest('li[data-value]'));
                if (!item) {
                    return;
                }

                F(toolbar2).setTitle(item.text);
                const imageUrl = F.htmlEncode(item.attrs.imageUrl);
                const description = F.htmlEncode(item.attrs.description);
                F(label2).setValue('<div style="text-align:center;margin-bottom:15px;"><img style="width:60px;" src="' + imageUrl +
                    '"/></div>' + description);


                F.slideLeft(panel1, panel2);
            });

        });

    </script>
</body>
</html>
