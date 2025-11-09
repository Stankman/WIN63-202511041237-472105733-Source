package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionUserBadgesEvent extends RoomSessionEvent
   {
      
      public static const USER_BADGES:String = "RSUBE_BADGES";
      
      private var _SafeStr_2533:int = 0;
      
      private var _SafeStr_2223:Array = [];
      
      public function RoomSessionUserBadgesEvent(param1:IRoomSession, param2:int, param3:Array, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSUBE_BADGES",param1,param4,param5);
         _SafeStr_2533 = param2;
         _SafeStr_2223 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get badges() : Array
      {
         return _SafeStr_2223;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2223 = "_-LQ"
 * @identifier _SafeStr_2533 = "_-g1E"
 */
