package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1702 implements IMessageParser
   {
      
      private var _SafeStr_2380:int;
      
      public function _SafeCls_1702()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2380 = param1.readInteger();
         return true;
      }
      
      public function get reason() : int
      {
         return _SafeStr_2380;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1702 = "_-w1A"
 * @identifier _SafeStr_2380 = "_-EY"
 */
