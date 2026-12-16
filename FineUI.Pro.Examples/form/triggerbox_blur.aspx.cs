using System;

namespace FineUI.Pro.Examples.form
{
    public partial class triggerbox_blur : PageBase
    {
        protected void Search(object sender, EventArgs e)
        {
            ShowSearchResult(TriggerBox1.Text);
        }

        protected void tbxNamed_Search(object sender, EventArgs e)
        {
            ShowSearchResult(tbxNamed.Text);
        }

        private void ShowSearchResult(string text)
        {
            var keyword = text?.Trim();
            ShowNotify(string.IsNullOrEmpty(keyword) ? "取消搜索！" : "在关键词“" + keyword + "”中搜索");
        }
    }
}
