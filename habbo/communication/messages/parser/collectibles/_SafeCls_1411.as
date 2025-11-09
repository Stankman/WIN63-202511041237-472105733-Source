package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1411 implements IMessageParser
   {
      
      public static var _SafeStr_3771:int = 0;
      
      public static var _SafeStr_3844:int = 1;
      
      private var _SafeStr_2263:int;
      
      public function _SafeCls_1411()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2263 = param1.readShort();
         return true;
      }
      
      public function get result() : int
      {
         return _SafeStr_2263;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1411 = "_-vX"
 * @identifier _SafeStr_2263 = "_-32D"
 * @identifier _SafeStr_3771 = "_-02C"
 * @identifier _SafeStr_3844 = "_-JL"
 */
