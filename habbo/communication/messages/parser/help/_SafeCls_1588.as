package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1588 implements IMessageParser
   {
      
      private var _SafeStr_2729:int;
      
      public function _SafeCls_1588()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2729 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2729 = param1.readInteger();
         return true;
      }
      
      public function get acceptanceTimeout() : int
      {
         return _SafeStr_2729;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1588 = "_-wo"
 * @identifier _SafeStr_2729 = "_-N2"
 */
