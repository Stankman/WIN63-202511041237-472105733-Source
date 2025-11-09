package com.sulake.habbo.roomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_912;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1322;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1856;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1595;
   import com.sulake.habbo.roomevents.events.WiredUserClickHandledEvent;
   
   public class WiredEnvironment implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_2128:HabboUserDefinedRoomEvents;
      
      private var _messageEvents:Array;
      
      private var _SafeStr_2809:Boolean = false;
      
      public function WiredEnvironment(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _SafeStr_2128 = param1;
         _messageEvents = [];
         _messageEvents.push(new _SafeCls_912(onWiredEnvironmentEvent));
         _messageEvents.push(new _SafeCls_1322(onWiredClickUserResponseEvent));
         for each(var _loc2_ in _messageEvents)
         {
            _SafeStr_2128.communication.addHabboConnectionMessageEvent(_loc2_);
         }
      }
      
      private function onWiredEnvironmentEvent(param1:_SafeCls_912) : void
      {
         var _loc2_:_SafeCls_1856 = param1.getParser();
         _SafeStr_2809 = _loc2_.hasClickUserWired;
      }
      
      private function onWiredClickUserResponseEvent(param1:_SafeCls_1322) : void
      {
         var _loc2_:_SafeCls_1595 = param1.getParser();
         _SafeStr_2128.events.dispatchEvent(new WiredUserClickHandledEvent("WIRED_USER_CLICK_HANDLED",_loc2_.index,_loc2_.openMenu));
      }
      
      public function clear() : void
      {
         _SafeStr_2809 = false;
      }
      
      public function get hasClickUserWired() : Boolean
      {
         return _SafeStr_2809;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_2809 = false;
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_2128.communication.removeHabboConnectionMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _SafeStr_2128 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_912 = "_-921"
 * @identifier _SafeCls_1322 = "_-T1k"
 * @identifier _SafeCls_1595 = "_-nd"
 * @identifier _SafeCls_1856 = "_-gc"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2809 = "_-oa"
 */
