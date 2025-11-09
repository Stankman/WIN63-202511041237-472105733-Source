package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1636 implements IMessageParser
   {
      
      private var _SafeStr_2763:int;
      
      private var _SafeStr_2814:String;
      
      public function _SafeCls_1636()
      {
         super();
      }
      
      public function get resultType() : int
      {
         return _SafeStr_2763;
      }
      
      public function get messageText() : String
      {
         return _SafeStr_2814;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2763 = -1;
         _SafeStr_2814 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2763 = param1.readInteger();
         _SafeStr_2814 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1636 = "_-M2Q"
 * @identifier _SafeStr_2763 = "_-Hn"
 * @identifier _SafeStr_2814 = "_-31G"
 */
