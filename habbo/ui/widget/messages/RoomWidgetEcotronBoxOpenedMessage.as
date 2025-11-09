package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetEcotronBoxOpenedMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10386:String = "RWEBOM_ECOTRONBOX_OPENED";
      
      private var _SafeStr_2250:String;
      
      private var _SafeStr_2592:int;
      
      public function RoomWidgetEcotronBoxOpenedMessage(param1:String, param2:String, param3:int)
      {
         super(param1);
         _SafeStr_2250 = param2;
         _SafeStr_2592 = param3;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_2250;
      }
      
      public function get classId() : int
      {
         return _SafeStr_2592;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2250 = "_-E1Q"
 * @identifier _SafeStr_2592 = "_-P5"
 * @identifier _SafeStr_10386 = "_-Ls"
 */
