package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1514 implements IMessageParser
   {
      
      private var _SafeStr_2577:int = 0;
      
      public function _SafeCls_1514()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2577 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2577 = param1.readInteger();
         return true;
      }
      
      public function get transferFee() : int
      {
         return _SafeStr_2577;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1514 = "_-7s"
 * @identifier _SafeStr_2577 = "_-4z"
 */
