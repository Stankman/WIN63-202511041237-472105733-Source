package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1568 implements IMessageParser
   {
      
      public static var _SafeStr_4189:int = 0;
      
      public static var _SafeStr_4082:int = 1;
      
      public static var _SafeStr_3885:int = 2;
      
      private var _SafeStr_2583:int;
      
      public function _SafeCls_1568()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2583 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2583 = param1.readShort();
         return true;
      }
      
      public function get errorCode() : int
      {
         return _SafeStr_2583;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1568 = "_-ie"
 * @identifier _SafeStr_2583 = "_-ui"
 * @identifier _SafeStr_3885 = "_-J1"
 * @identifier _SafeStr_4082 = "_-Q1D"
 * @identifier _SafeStr_4189 = "_-A2v"
 */
