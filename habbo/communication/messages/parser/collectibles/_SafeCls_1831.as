package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1831 implements IMessageParser
   {
      
      private var _SafeStr_2549:int = 0;
      
      public function _SafeCls_1831()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2549 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2549 = param1.readInteger();
         return true;
      }
      
      public function get silverBalance() : int
      {
         return _SafeStr_2549;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1831 = "_-A2O"
 * @identifier _SafeStr_2549 = "_-O14"
 */
