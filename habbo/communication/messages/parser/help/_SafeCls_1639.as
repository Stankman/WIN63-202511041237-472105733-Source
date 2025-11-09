package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1639 implements IMessageParser
   {
      
      private var _SafeStr_2793:String;
      
      private var _SafeStr_3130:int;
      
      public function _SafeCls_1639()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2793 = param1.readString();
         _SafeStr_3130 = param1.readInteger();
         return true;
      }
      
      public function get chatMessage() : String
      {
         return _SafeStr_2793;
      }
      
      public function get senderId() : int
      {
         return _SafeStr_3130;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1639 = "_-9H"
 * @identifier _SafeStr_2793 = "_-Z1g"
 * @identifier _SafeStr_3130 = "_-v6"
 */
