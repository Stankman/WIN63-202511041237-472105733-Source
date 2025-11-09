package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1530 implements IMessageParser
   {
      
      private var _SafeStr_2512:String;
      
      public function _SafeCls_1530()
      {
         super();
      }
      
      public function get message() : String
      {
         return _SafeStr_2512;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2512 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2512 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1530 = "_-B2z"
 * @identifier _SafeStr_2512 = "_-zR"
 */
