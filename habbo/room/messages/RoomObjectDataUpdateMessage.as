package com.sulake.habbo.room.messages
{
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectDataUpdateMessage extends RoomObjectUpdateMessage
   {
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_2158:IStuffData = null;
      
      private var _SafeStr_2830:Number = NaN;
      
      public function RoomObjectDataUpdateMessage(param1:int, param2:IStuffData, param3:Number = NaN)
      {
         super(null,null);
         _SafeStr_2288 = param1;
         _SafeStr_2158 = param2;
         _SafeStr_2830 = param3;
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function get data() : IStuffData
      {
         return _SafeStr_2158;
      }
      
      public function get extra() : Number
      {
         return _SafeStr_2830;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2830 = "_-84"
 */
