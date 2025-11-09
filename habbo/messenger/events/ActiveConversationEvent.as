package com.sulake.habbo.messenger.events
{
   import flash.events.Event;
   
   public class ActiveConversationEvent extends Event
   {
      
      public static const ACTIVE_CONVERSATION_COUNT_CHANGED:String = "ACCE_changed";
      
      private var _SafeStr_9846:int;
      
      private var _hasUnread:Boolean;
      
      public function ActiveConversationEvent(param1:String, param2:int, param3:Boolean)
      {
         super(param1);
         _SafeStr_9846 = param2;
         _hasUnread = param3;
      }
      
      public function get activeConversationsCount() : int
      {
         return _SafeStr_9846;
      }
      
      public function get hasUnread() : Boolean
      {
         return _hasUnread;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9846 = "_-DY"
 */
