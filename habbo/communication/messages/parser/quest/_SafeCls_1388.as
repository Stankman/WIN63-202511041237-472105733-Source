package com.sulake.habbo.communication.messages.parser.quest
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1388 implements IMessageParser
   {
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_2494:int;
      
      private var _SafeStr_2682:int;
      
      public function _SafeCls_1388()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2288 = -1;
         _SafeStr_2494 = -1;
         _SafeStr_2682 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2288 = param1.readInteger();
         _SafeStr_2494 = param1.readInteger();
         _SafeStr_2682 = param1.readInteger();
         return true;
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function get userCount() : int
      {
         return _SafeStr_2494;
      }
      
      public function get userCountGoal() : int
      {
         return _SafeStr_2682;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1388 = "_-22e"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2494 = "_-92E"
 * @identifier _SafeStr_2682 = "_-11k"
 */
