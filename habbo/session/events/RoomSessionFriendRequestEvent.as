package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionFriendRequestEvent extends RoomSessionEvent
   {
      
      public static const FRIEND_REQUEST:String = "RSFRE_FRIEND_REQUEST";
      
      private var _SafeStr_2805:int = 0;
      
      private var _SafeStr_2533:int = 0;
      
      private var _userName:String;
      
      public function RoomSessionFriendRequestEvent(param1:IRoomSession, param2:int, param3:int, param4:String, param5:Boolean = false, param6:Boolean = false)
      {
         super("RSFRE_FRIEND_REQUEST",param1,param5,param6);
         _SafeStr_2805 = param2;
         _SafeStr_2533 = param3;
         _userName = param4;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_2805;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2805 = "_-Q1v"
 */
