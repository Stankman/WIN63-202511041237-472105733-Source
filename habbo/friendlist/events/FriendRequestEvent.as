package com.sulake.habbo.friendlist.events
{
   import flash.events.Event;
   
   public class FriendRequestEvent extends Event
   {
      
      public static const ACCEPTED:String = "FRE_ACCEPTED";
      
      public static const DECLINED:String = "FRE_DECLINED";
      
      private var _SafeStr_2805:int;
      
      public function FriendRequestEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_2805 = param2;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_2805;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2805 = "_-Q1v"
 */
