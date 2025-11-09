package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1543 implements IMessageParser
   {
      
      private var _SafeStr_3307:String;
      
      public function _SafeCls_1543()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_3307 = param1.readString();
         return true;
      }
      
      public function get infoUrl() : String
      {
         return _SafeStr_3307;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1543 = "_-Lv"
 * @identifier _SafeStr_3307 = "_-Q2"
 */
