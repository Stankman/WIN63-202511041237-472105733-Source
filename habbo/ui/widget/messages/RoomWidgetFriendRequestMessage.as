package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetFriendRequestMessage extends RoomWidgetMessage
   {
      
      public static const ACCEPT:String = "RWFRM_ACCEPT";
      
      public static const DECLINE:String = "RWFRM_DECLINE";
      
      private var _SafeStr_2805:int = 0;
      
      public function RoomWidgetFriendRequestMessage(param1:String, param2:int = 0)
      {
         super(param1);
         _SafeStr_2805 = param2;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_2805;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2805 = "_-Q1v"
 */
