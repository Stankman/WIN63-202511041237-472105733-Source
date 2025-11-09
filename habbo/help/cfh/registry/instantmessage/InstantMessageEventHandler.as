package com.sulake.habbo.help.cfh.registry.instantmessage
{
   import _SafePkg_220._SafeCls_781;
   import _SafePkg_220._SafeCls_276;
   import _SafePkg_1370._SafeCls_1447;
   import _SafePkg_1370._SafeCls_1810;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.help.HabboHelp;
   
   public class InstantMessageEventHandler implements _SafeCls_47
   {
      
      private var _SafeStr_6578:HabboHelp;
      
      public function InstantMessageEventHandler(param1:HabboHelp)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_6578.addMessageEvent(new _SafeCls_781(onInstantMessage));
         _SafeStr_6578.addMessageEvent(new _SafeCls_276(onRoomInvite));
      }
      
      public function onInstantMessage(param1:_SafeCls_781) : void
      {
         var _loc2_:_SafeCls_1810 = param1.getParser();
         if(_loc2_.chatId < 0)
         {
            _SafeStr_6578.instantMessageRegistry.addItem(_loc2_.chatId,_loc2_.senderName,_loc2_.messageText);
         }
         else
         {
            _SafeStr_6578.instantMessageRegistry.addItem(_loc2_.chatId,_loc2_.senderName,_loc2_.messageText);
         }
      }
      
      public function onRoomInvite(param1:_SafeCls_276) : void
      {
         var _loc2_:_SafeCls_1447 = param1.getParser();
         _SafeStr_6578.instantMessageRegistry.addItem(_loc2_.senderId,"",_loc2_.messageText);
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6578)
            {
               _SafeStr_6578 = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6578 == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_276 = "_-o1H"
 * @identifier _SafeCls_781 = "_-ma"
 * @identifier _SafeCls_1447 = "_-81q"
 * @identifier _SafeCls_1810 = "_-H1O"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_1370 = "_-a1e"
 * @identifier _SafeStr_6578 = "_-w1v"
 */
