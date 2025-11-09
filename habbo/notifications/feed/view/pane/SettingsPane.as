package com.sulake.habbo.notifications.feed.view.pane
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.notifications.feed.FeedSettings;
   import com.sulake.habbo.notifications.feed.NotificationView;
   
   public class SettingsPane extends AbstractPane
   {
      
      public function SettingsPane(param1:String, param2:NotificationView, param3:_SafeCls_5986)
      {
         super(param1,param2,param3,2);
         applySettingsToView();
         _window.procedure = onWindowEventProc;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      private function applySettingsToView() : void
      {
         var _loc1_:FeedSettings = _SafeStr_6663.controller.getSettings();
         _loc1_.getVisibleFeedCategories();
      }
      
      public function onWindowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:FeedSettings = null;
         var _loc5_:int = 0;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _SafeStr_6663.controller.getSettings();
            for each(var _loc4_ in param2.tags)
            {
               switch(_loc4_)
               {
                  case "ME":
                     _loc5_ = 0;
                     break;
                  case "HOTEL":
                     _loc5_ = 2;
                     break;
                  case "FRIENDS":
                     _loc5_ = 1;
               }
               _loc3_.toggleVisibleFeedCategory(_loc5_);
            }
            applySettingsToView();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6663 = "_-2f"
 */
