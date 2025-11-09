package com.sulake.habbo.communication.messages.parser.quest
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1425 implements IMessageParser
   {
      
      private var _SafeStr_2612:String;
      
      public function _SafeCls_1425()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2612 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2612 = param1.readString();
         return true;
      }
      
      public function get imageUri() : String
      {
         return _SafeStr_2612;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1425 = "_-81E"
 * @identifier _SafeStr_2612 = "_-92a"
 */
