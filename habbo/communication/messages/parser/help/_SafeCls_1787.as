package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1787 implements IMessageParser
   {
      
      private var _SafeStr_3137:int;
      
      private var _SafeStr_2814:String;
      
      public function _SafeCls_1787()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_3137 = param1.readInteger();
         _SafeStr_2814 = param1.readString();
         return true;
      }
      
      public function get closeReason() : int
      {
         return _SafeStr_3137;
      }
      
      public function get messageText() : String
      {
         return _SafeStr_2814;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1787 = "_-M2W"
 * @identifier _SafeStr_2814 = "_-31G"
 * @identifier _SafeStr_3137 = "_-Av"
 */
