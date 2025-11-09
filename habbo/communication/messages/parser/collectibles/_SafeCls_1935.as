package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1935 implements IMessageParser
   {
      
      private var _SafeStr_2586:int = 0;
      
      public function _SafeCls_1935()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2586 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2586 = param1.readInteger();
         return true;
      }
      
      public function get totalTokens() : int
      {
         return _SafeStr_2586;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1935 = "_-sX"
 * @identifier _SafeStr_2586 = "_-1K"
 */
