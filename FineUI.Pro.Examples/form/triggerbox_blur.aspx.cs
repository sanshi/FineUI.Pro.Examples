using System;

namespace FineUI.Pro.Examples.form
{
    public partial class triggerbox_blur : PageBase
    {
        protected void Search(object sender, EventArgs e)
        {
            var keyword = TriggerBox1.Text?.Trim();
            ShowNotify(string.IsNullOrEmpty(keyword) ? "取消搜索！" : "在关键词“" + keyword + "”中搜索");
        }
    }
}
