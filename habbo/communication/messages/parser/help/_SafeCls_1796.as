package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1796 implements IMessageParser
   {
      
      private var _SafeStr_2585:int = 0;
      
      private var _roomName:String = "";
      
      public function _SafeCls_1796()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2585 = param1.readInteger();
         _roomName = param1.readString();
         return true;
      }
      
      public function getRoomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function getRoomName() : String
      {
         return _roomName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1796 = "_-RJ"
 * @identifier _SafeStr_2585 = "_-s1W"
 */
