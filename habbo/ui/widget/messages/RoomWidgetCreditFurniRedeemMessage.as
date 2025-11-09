package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetCreditFurniRedeemMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10842:String = "RWFCRM_REDEEM";
      
      private var _SafeStr_2599:int;
      
      public function RoomWidgetCreditFurniRedeemMessage(param1:String, param2:int)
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
 * @identifier _SafeStr_10842 = "_-L19"
 */
