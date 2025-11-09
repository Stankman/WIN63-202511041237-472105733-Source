package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1575 implements IMessageParser
   {
      
      public static const _SafeStr_4126:int = 0;
      
      public static const _SafeStr_4267:int = 1;
      
      public static const _SafeStr_4286:int = 2;
      
      public static const _SafeStr_4195:int = 3;
      
      public static const _SafeStr_4236:int = 4;
      
      private var _SafeStr_2583:int;
      
      public function _SafeCls_1575()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2583 = param1.readInteger();
         return true;
      }
      
      public function get errorCode() : int
      {
         return _SafeStr_2583;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1575 = "_-D1C"
 * @identifier _SafeStr_2583 = "_-ui"
 * @identifier _SafeStr_4126 = "_-GT"
 * @identifier _SafeStr_4195 = "_-dQ"
 * @identifier _SafeStr_4236 = "_-mh"
 * @identifier _SafeStr_4267 = "_-39"
 * @identifier _SafeStr_4286 = "_-l2"
 */
