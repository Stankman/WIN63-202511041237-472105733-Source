package com.sulake.habbo.friendbar.events
{
   import flash.events.Event;
   
   public class FindFriendsNotificationEvent extends Event
   {
      
      public static const TYPE:String = "FIND_FRIENDS_RESULT";
      
      private var _SafeStr_2403:Boolean;
      
      public function FindFriendsNotificationEvent(param1:Boolean)
      {
         _SafeStr_2403 = param1;
         super("FIND_FRIENDS_RESULT");
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_2403;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2403 = "_-Ua"
 */
