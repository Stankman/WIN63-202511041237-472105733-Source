package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1710 implements IMessageParser
   {
      
      private var _SafeStr_2628:Boolean;
      
      public function _SafeCls_1710()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2628 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2628 = param1.readBoolean();
         return true;
      }
      
      public function get enabled() : Boolean
      {
         return _SafeStr_2628;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1710 = "_-21F"
 * @identifier _SafeStr_2628 = "_-51a"
 */
