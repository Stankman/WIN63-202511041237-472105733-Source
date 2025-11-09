package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1592 implements IMessageParser
   {
      
      private var _SafeStr_3384:int = 0;
      
      public function _SafeCls_1592()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_3384 = param1.readInteger();
         return true;
      }
      
      public function get endReason() : int
      {
         return _SafeStr_3384;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1592 = "_-J2K"
 * @identifier _SafeStr_3384 = "_-1v"
 */
