package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetClothingChangeMessage extends RoomWidgetMessage
   {
      
      public static const REQUEST_EDITOR:String = "RWCCM_REQUEST_EDITOR";
      
      private var _SafeStr_2599:int = 0;
      
      private var _SafeStr_3189:int = 0;
      
      private var _SafeStr_2585:int = 0;
      
      private var _SafeStr_2253:String = "";
      
      public function RoomWidgetClothingChangeMessage(param1:String, param2:String, param3:int, param4:int, param5:int)
      {
         super(param1);
         _SafeStr_2253 = param2;
         _SafeStr_2599 = param3;
         _SafeStr_3189 = param4;
         _SafeStr_2585 = param5;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get objectCategory() : int
      {
         return _SafeStr_3189;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3189 = "_-L1E"
 */
