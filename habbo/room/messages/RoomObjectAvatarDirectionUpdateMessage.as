package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.utils.IVector3d;
   
   public class RoomObjectAvatarDirectionUpdateMessage extends RoomObjectUpdateMessage
   {
      
      private var _SafeStr_3385:int;
      
      public function RoomObjectAvatarDirectionUpdateMessage(param1:IVector3d, param2:IVector3d, param3:int)
      {
         super(param1,param2);
         _SafeStr_3385 = param3;
      }
      
      public function get dirHead() : int
      {
         return _SafeStr_3385;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3385 = "_-mz"
 */
