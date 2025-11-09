package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1512 implements IMessageParser
   {
      
      private var _SafeStr_2678:_SafeCls_2039;
      
      public function _SafeCls_1512()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2678 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2678 = new _SafeCls_2039(param1);
         return true;
      }
      
      public function get quest() : _SafeCls_2039
      {
         return _SafeStr_2678;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1512 = "_-p1L"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2678 = "_-ct"
 */
