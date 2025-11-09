package com.sulake.habbo.notifications.feed.view.pane
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.notifications.feed.NotificationView;
   import com.sulake.habbo.notifications.feed.view.content._SafeCls_6234;
   
   public class StreamPane extends AbstractPane
   {
      
      private var _SafeStr_2134:IItemListWindow;
      
      public function StreamPane(param1:String, param2:NotificationView, param3:_SafeCls_5986)
      {
         super(param1,param2,param3,1);
         _SafeStr_2134 = _window.findChildByName("list") as IItemListWindow;
      }
      
      override public function dispose() : void
      {
         _SafeStr_2134 = null;
         super.dispose();
      }
      
      public function addItem(param1:_SafeCls_6234) : void
      {
         _SafeStr_2134.addListItem(param1.window);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6234 = "_-ON"
 * @identifier _SafeStr_2134 = "_-q1N"
 */
