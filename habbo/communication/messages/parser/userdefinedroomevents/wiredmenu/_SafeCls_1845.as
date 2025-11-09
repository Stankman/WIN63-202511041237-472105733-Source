package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_218.WiredRoomStatsData;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1845 implements IMessageParser
   {
      
      private var _SafeStr_2545:WiredRoomStatsData;
      
      public function _SafeCls_1845()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2545 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2545 = new WiredRoomStatsData(param1);
         return true;
      }
      
      public function get roomStats() : WiredRoomStatsData
      {
         return _SafeStr_2545;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1845 = "_-W6"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafeStr_2545 = "_-O2O"
 */
