package com.sulake.habbo.room.messages
{
   import com.sulake.room.utils.IVector3d;
   
   public class RoomObjectAvatarUpdateMessage extends RoomObjectMoveUpdateMessage
   {
      
      private var _SafeStr_3385:int;
      
      private var _SafeStr_3179:Boolean;
      
      private var _SafeStr_8963:Number;
      
      public function RoomObjectAvatarUpdateMessage(param1:IVector3d, param2:IVector3d, param3:IVector3d, param4:int, param5:Boolean, param6:Number, param7:Number = NaN, param8:* = false)
      {
         super(param1,param2,param3,param7,false,param8);
         _SafeStr_3385 = param4;
         _SafeStr_3179 = param5;
         _SafeStr_8963 = param6;
      }
      
      public function get dirHead() : int
      {
         return _SafeStr_3385;
      }
      
      public function get canStandUp() : Boolean
      {
         return _SafeStr_3179;
      }
      
      public function get baseY() : Number
      {
         return _SafeStr_8963;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3179 = "_-H1g"
 * @identifier _SafeStr_3385 = "_-mz"
 * @identifier _SafeStr_8963 = "_-O1D"
 */
