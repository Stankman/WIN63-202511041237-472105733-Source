package com.sulake.habbo.notifications.feed.view.pane
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.notifications.feed.NotificationView;
   
   public class InfoPane extends AbstractPane
   {
      
      public function InfoPane(param1:String, param2:NotificationView, param3:_SafeCls_5986)
      {
         super(param1,param2,param3,2);
         (_window.findChildByName("info_ok") as _SafeCls_6112).addEventListener("WME_CLICK",onOkClick);
      }
      
      override public function dispose() : void
      {
         var _loc1_:_SafeCls_6112 = null;
         super.dispose();
         if(_window)
         {
            _loc1_ = _window.findChildByName("info_ok") as _SafeCls_6112;
            if(_loc1_)
            {
               _loc1_.removeEventListener("WME_CLICK",onOkClick);
               _loc1_ = null;
            }
         }
      }
      
      private function onOkClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_6663.closePaneLevel(2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeStr_6663 = "_-2f"
 */
