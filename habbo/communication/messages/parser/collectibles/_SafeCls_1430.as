package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1430 implements IMessageParser
   {
      
      public static var _SafeStr_3844:int = 0;
      
      public static var _SafeStr_3771:int = 1;
      
      public static var _SafeStr_4085:int = 2;
      
      private var _SafeStr_2721:int;
      
      public function _SafeCls_1430()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2721 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2721 = param1.readShort();
         return true;
      }
      
      public function get mintResult() : int
      {
         return _SafeStr_2721;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1430 = "_-QT"
 * @identifier _SafeStr_2721 = "_-71c"
 * @identifier _SafeStr_3771 = "_-02C"
 * @identifier _SafeStr_3844 = "_-JL"
 * @identifier _SafeStr_4085 = "_-Q1n"
 */
