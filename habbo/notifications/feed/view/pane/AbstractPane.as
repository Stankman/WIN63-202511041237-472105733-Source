package com.sulake.habbo.notifications.feed.view.pane
{
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.notifications.feed.NotificationView;
   
   public class AbstractPane implements _SafeCls_6308
   {
      
      public static const PANE_VIEW_LEVEL_BASE:int = 0;
      
      public static const PANE_VIEW_LEVEL_FEED:int = 1;
      
      public static const PANE_VIEW_LEVEL_MODAL:int = 2;
      
      protected var _SafeStr_2472:Boolean;
      
      protected var _SafeStr_7417:Boolean;
      
      private var _SafeStr_9733:int;
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_6663:NotificationView;
      
      protected var _name:String;
      
      public function AbstractPane(param1:String, param2:NotificationView, param3:_SafeCls_5986, param4:int)
      {
         super();
         if(param3 == null)
         {
            throw new Exception("Window was null for feed pane: " + param1);
         }
         _name = param1;
         _SafeStr_6663 = param2;
         _SafeStr_9733 = param4;
         _window = param3;
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get paneLevel() : int
      {
         return _SafeStr_9733;
      }
      
      public function set isVisible(param1:Boolean) : void
      {
         _SafeStr_7417 = param1;
         _window.visible = _SafeStr_7417;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_7417;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6308 = "_-jR"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6663 = "_-2f"
 * @identifier _SafeStr_7417 = "_-A14"
 * @identifier _SafeStr_9733 = "_-1c"
 */
