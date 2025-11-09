package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1714 implements IMessageParser
   {
      
      private var _SafeStr_2728:_SafeCls_2039;
      
      private var _SafeStr_3148:Boolean;
      
      public function _SafeCls_1714()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2728 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2728 = new _SafeCls_2039(param1);
         _SafeStr_3148 = param1.readBoolean();
         return true;
      }
      
      public function get questData() : _SafeCls_2039
      {
         return _SafeStr_2728;
      }
      
      public function get showDialog() : Boolean
      {
         return _SafeStr_3148;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1714 = "_-aL"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2728 = "_-C0"
 * @identifier _SafeStr_3148 = "_-5s"
 */
