package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetEcotronBoxOpenMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10548:String = "RWEBOM_OPEN_ECOTRONBOX";
      
      private var _SafeStr_2599:int;
      
      public function RoomWidgetEcotronBoxOpenMessage(param1:String, param2:int)
      {
         super(param1);
         _SafeStr_2599 = param2;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_10548 = "_-A1l"
 */
