package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_477._SafeCls_1998;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1382 implements IMessageParser
   {
      
      private var _SafeStr_2158:_SafeCls_1998;
      
      public function _SafeCls_1382()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2158 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2158 = new _SafeCls_1998(param1);
         return true;
      }
      
      public function get data() : _SafeCls_1998
      {
         return _SafeStr_2158;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1382 = "_-W1i"
 * @identifier _SafeCls_1998 = "_-y1r"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2158 = "_-G1A"
 */
