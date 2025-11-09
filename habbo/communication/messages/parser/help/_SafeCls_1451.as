package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1451 implements IMessageParser
   {
      
      private var _SafeStr_2764:Boolean;
      
      public function _SafeCls_1451()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2764 = param1.readBoolean();
         return true;
      }
      
      public function get isTyping() : Boolean
      {
         return _SafeStr_2764;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1451 = "_-Y1u"
 * @identifier _SafeStr_2764 = "_-e1B"
 */
