package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2025;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1389 implements IMessageParser
   {
      
      private var _SafeStr_2534:_SafeCls_2025;
      
      public function _SafeCls_1389()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2534 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2534 = new _SafeCls_2025(param1);
         return true;
      }
      
      public function get def() : _SafeCls_2025
      {
         return _SafeStr_2534;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1389 = "_-t1Y"
 * @identifier _SafeCls_2025 = "_-I1b"
 * @identifier _SafeStr_2534 = "_-p1Q"
 */
