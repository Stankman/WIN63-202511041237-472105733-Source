package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   
   public class PickedIssuesView implements IIssueBrowserView
   {
      
      private var _SafeStr_8213:IssueManager;
      
      private var _SafeStr_7563:IssueBrowser;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_9562:IssueListView;
      
      public function PickedIssuesView(param1:IssueManager, param2:IssueBrowser, param3:_SafeCls_5986)
      {
         super();
         _SafeStr_8213 = param1;
         _SafeStr_7563 = param2;
         _window = param3;
         _window.visible = false;
         var _loc4_:IItemListWindow = _window.findChildByName("issue_list") as IItemListWindow;
         _SafeStr_9562 = new IssueListView(param1,param2,_loc4_);
      }
      
      public function get view() : _SafeCls_5986
      {
         return _window;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _window.visible = param1;
      }
      
      public function update() : void
      {
         var _loc1_:Array = _SafeStr_8213.getBundles("issue_bundle_picked");
         _SafeStr_9562.update(_loc1_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_7563 = "_-N1d"
 * @identifier _SafeStr_8213 = "_-Xs"
 * @identifier _SafeStr_9562 = "_-12q"
 */
