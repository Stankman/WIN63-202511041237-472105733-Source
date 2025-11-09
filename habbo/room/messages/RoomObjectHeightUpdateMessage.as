package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.utils.IVector3d;
   
   public class RoomObjectHeightUpdateMessage extends RoomObjectUpdateMessage
   {
      
      private var _SafeStr_2160:Number;
      
      public function RoomObjectHeightUpdateMessage(param1:IVector3d, param2:IVector3d, param3:Number)
      {
         super(param1,param2);
         _SafeStr_2160 = param3;
      }
      
      public function get height() : Number
      {
         return _SafeStr_2160;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2160 = "_-O1k"
 */
