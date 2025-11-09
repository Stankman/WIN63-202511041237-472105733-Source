package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1793 implements IMessageParser
   {
      
      private var _SafeStr_2618:int;
      
      private var _SafeStr_3013:int;
      
      private var _SafeStr_2467:int;
      
      public function _SafeCls_1793()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2618 = param1.readInteger();
         _SafeStr_3013 = param1.readInteger();
         _SafeStr_2467 = param1.readInteger();
         return true;
      }
      
      public function get score() : int
      {
         return _SafeStr_2618;
      }
      
      public function get highestScore() : int
      {
         return _SafeStr_3013;
      }
      
      public function get level() : int
      {
         return _SafeStr_2467;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1793 = "_-r4"
 * @identifier _SafeStr_2467 = "_-o5"
 * @identifier _SafeStr_2618 = "_-G1Y"
 * @identifier _SafeStr_3013 = "_-3x"
 */
