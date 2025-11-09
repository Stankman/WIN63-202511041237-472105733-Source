package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetMessage
   {
      
      public static const WIDGET_MESSAGE_TEST:String = "RWM_MESSAGE_TEST";
      
      private var _SafeStr_2391:String = "";
      
      public function RoomWidgetMessage(param1:String)
      {
         super();
         _SafeStr_2391 = param1;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 */
