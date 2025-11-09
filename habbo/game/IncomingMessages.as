package com.sulake.habbo.game
{
   import _SafePkg_272._SafeCls_863;
   import _SafePkg_272._SafeCls_1163;
   import _SafePkg_272._SafeCls_1306;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication._SafeCls_59;
   
   public class IncomingMessages implements _SafeCls_47
   {
      
      private var _gameManager:HabboGameManager;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function IncomingMessages(param1:HabboGameManager)
      {
         super();
         _gameManager = param1;
         var _loc2_:_SafeCls_59 = _gameManager.communication;
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1163(onHotelClosed));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1306(onHotelClosed));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_863(onHotelClosed));
      }
      
      public function dispose() : void
      {
         _gameManager = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function onHotelClosed(param1:IMessageEvent) : void
      {
         _gameManager.hotelClosed = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_863 = "_-123"
 * @identifier _SafeCls_1163 = "_-FD"
 * @identifier _SafeCls_1306 = "_-sU"
 * @identifier _SafePkg_272 = "_-41t"
 * @identifier _SafeStr_2472 = "_-71o"
 */
