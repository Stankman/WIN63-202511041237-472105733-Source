package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetOpenProfileMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10549:String = "RWOPEM_OPEN_USER_PROFILE";
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_9481:String;
      
      public function RoomWidgetOpenProfileMessage(param1:String, param2:int, param3:String)
      {
         super(param1);
         _SafeStr_2533 = param2;
         _SafeStr_9481 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get trackingLocation() : String
      {
         return _SafeStr_9481;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_9481 = "_-vd"
 * @identifier _SafeStr_10549 = "_-Y1g"
 */
