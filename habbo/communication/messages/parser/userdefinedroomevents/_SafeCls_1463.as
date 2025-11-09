package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2073;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1463 implements IMessageParser
   {
      
      private var _SafeStr_2534:_SafeCls_2073;
      
      public function _SafeCls_1463()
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
         _SafeStr_2534 = new _SafeCls_2073(param1);
         return true;
      }
      
      public function get def() : _SafeCls_2073
      {
         return _SafeStr_2534;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1463 = "_-wR"
 * @identifier _SafeCls_2073 = "_-5j"
 * @identifier _SafeStr_2534 = "_-p1Q"
 */
