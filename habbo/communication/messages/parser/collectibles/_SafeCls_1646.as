package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1646 implements IMessageParser
   {
      
      private var _SafeStr_2290:*;
      
      public function _SafeCls_1646()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2290 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2290 = param1.readShort();
         return true;
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_2290 == 0;
      }
      
      public function get resultCode() : *
      {
         return _SafeStr_2290;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1646 = "_-E2o"
 * @identifier _SafeStr_2290 = "_-I1X"
 */
