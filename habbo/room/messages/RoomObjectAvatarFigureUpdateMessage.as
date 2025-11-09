package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarFigureUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_9748:String;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_2980:Boolean;
      
      public function RoomObjectAvatarFigureUpdateMessage(param1:String, param2:String = null, param3:String = null, param4:Boolean = false)
      {
         super();
         _SafeStr_2519 = param1;
         _SafeStr_2253 = param2;
         _SafeStr_9748 = param3;
         _SafeStr_2980 = param4;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get race() : String
      {
         return _SafeStr_9748;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get isRiding() : Boolean
      {
         return _SafeStr_2980;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2980 = "_-l4"
 * @identifier _SafeStr_9748 = "_-L1J"
 */
