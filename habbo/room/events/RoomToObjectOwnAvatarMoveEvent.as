package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomToObjectEvent;
   import com.sulake.room.utils.IVector3d;
   
   public class RoomToObjectOwnAvatarMoveEvent extends RoomToObjectEvent
   {
      
      public static const MOVE_TO:String = "ROAME_MOVE_TO";
      
      private var _SafeStr_6749:IVector3d;
      
      public function RoomToObjectOwnAvatarMoveEvent(param1:String, param2:IVector3d, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_6749 = param2;
      }
      
      public function get targetLoc() : IVector3d
      {
         return _SafeStr_6749;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6749 = "_-DO"
 */
