package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1920 implements IMessageParser
   {
      
      private var _SafeStr_3353:int;
      
      public function _SafeCls_1920()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_3353 = param1.readInteger();
         return true;
      }
      
      public function getRequesterRoomId() : int
      {
         return _SafeStr_3353;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1920 = "_-gr"
 * @identifier _SafeStr_3353 = "_-fB"
 */
