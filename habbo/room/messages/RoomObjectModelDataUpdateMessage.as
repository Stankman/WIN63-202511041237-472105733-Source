package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectModelDataUpdateMessage extends RoomObjectUpdateMessage
   {
      
      private var _numberKey:String;
      
      private var _SafeStr_9682:int;
      
      public function RoomObjectModelDataUpdateMessage(param1:String, param2:int)
      {
         super(null,null);
         _numberKey = param1;
         _SafeStr_9682 = param2;
      }
      
      public function get numberKey() : String
      {
         return _numberKey;
      }
      
      public function get numberValue() : int
      {
         return _SafeStr_9682;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9682 = "_-RQ"
 */
