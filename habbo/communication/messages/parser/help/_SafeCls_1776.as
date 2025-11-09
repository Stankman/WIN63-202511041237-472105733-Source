package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1776 implements IMessageParser
   {
      
      private var _SafeStr_2653:int;
      
      private var _SafeStr_2555:String;
      
      public function _SafeCls_1776()
      {
         super();
      }
      
      public function get questionId() : int
      {
         return _SafeStr_2653;
      }
      
      public function get answerText() : String
      {
         return _SafeStr_2555;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2653 = -1;
         _SafeStr_2555 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2653 = param1.readInteger();
         _SafeStr_2555 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1776 = "_-415"
 * @identifier _SafeStr_2555 = "_-t1E"
 * @identifier _SafeStr_2653 = "_-A2g"
 */
