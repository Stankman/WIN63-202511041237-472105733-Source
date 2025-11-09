package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1812 implements IMessageParser
   {
      
      private var _SafeStr_2635:int = 0;
      
      public function _SafeCls_1812()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2635 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2635 = param1.readInteger();
         return true;
      }
      
      public function get emeraldBalance() : int
      {
         return _SafeStr_2635;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1812 = "_-J1f"
 * @identifier _SafeStr_2635 = "_-m1y"
 */
