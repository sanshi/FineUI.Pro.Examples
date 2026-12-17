using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Data;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System.IO;

using FineUI.Pro;
using AspNet = System.Web.UI.WebControls;


namespace FineUI.Pro.Examples
{
    public class MobilePageBase : PageBase
    {

        #region static readonly

        protected static readonly string DATALIST_ITEM_TEMPLATE = "<table class=\"item-table\"><tr><td><img class=\"item-img\" src=\"{0}\"><div class=\"item-text\">{1}</div><div class=\"item-desc\">{2}</div></td></tr></table>";

        protected static readonly string DATALIST_SIMPLE_ITEM_TEMPLATE = "<table class=\"item-table\"><tr><td><img class=\"item-img\" src=\"{0}\"><div class=\"item-text\">{1}</div></td></tr></table>";
        
        #endregion

        #region OnInit

        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            var pm = PageManager.Instance;

            // 如果不是AJAX回发
            if (pm != null && !pm.IsFineUIAjaxPostBack && !Constants.IS_COMMUNITY_EDITION)
            {
                // 强制设为移动设备自适应
                pm.MobileAdaption = true;
                //pm.DisplayMode = DisplayMode.Large;             
            }

        }

       
        #endregion

        #region ShowNotify

        /// <summary>
        /// 显示通知对话框
        /// </summary>
        /// <param name="message"></param>
        public override void ShowNotify(string message)
        {
            ShowNotify(message, MessageBoxKind.None);
        }

        // 移动端通知：构建统一配置的 Notify（消息由调用方分别按普通文本 / 可信 HTML 设置）
        private Notify CreateMobileNotify(MessageBoxKind messageKind)
        {
            Notify notify = new Notify();
            notify.Target = Target.Self;
            notify.ShowHeader = false;
            notify.PositionX = Position.Center;
            notify.PositionY = Position.Center;
            notify.MessageBoxKind = messageKind;
            notify.MessageAlign = TextAlign.Center;
            notify.MinWidth = 200;
            notify.DisplayMilliseconds = 3000;
            notify.IsModal = true;
            notify.HideOnMaskClick = true;
            return notify;
        }

        /// <summary>
        /// 显示通知对话框（普通文本，HTML 转义）
        /// </summary>
        /// <param name="message"></param>
        /// <param name="messageKind"></param>
        public override void ShowNotify(string message, MessageBoxKind messageKind)
        {
            Notify notify = CreateMobileNotify(messageKind);
            notify.Message = message;
            notify.Show();
        }

        /// <summary>
        /// 显示通知对话框（可信 HTML，原样输出不转义）
        /// </summary>
        /// <param name="message"></param>
        public override void ShowNotify(RawHtml message)
        {
            ShowNotify(message, MessageBoxKind.None);
        }

        /// <summary>
        /// 显示通知对话框（可信 HTML，原样输出不转义）
        /// </summary>
        /// <param name="message"></param>
        /// <param name="messageKind"></param>
        public override void ShowNotify(RawHtml message, MessageBoxKind messageKind)
        {
            Notify notify = CreateMobileNotify(messageKind);
            notify.MessageRawHtml = message;
            notify.Show();
        }


        #endregion

    }

}
