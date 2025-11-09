package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionDanceEvent extends RoomSessionEvent
   {
      
      public static const _SafeStr_10122:String = "RSDE_DANCE";
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_3625:int;
      
      public function RoomSessionDanceEvent(param1:IRoomSession, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSDE_DANCE",param1,param4,param5);
         _SafeStr_2533 = param2;
         _SafeStr_3625 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get danceStyle() : int
      {
         return _SafeStr_3625;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_3625 = "_-P11"
 * @identifier _SafeStr_10122 = "_-fA"
 */
