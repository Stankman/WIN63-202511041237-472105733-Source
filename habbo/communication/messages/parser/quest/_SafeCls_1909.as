package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1909 implements IMessageParser
   {
      
      private var _SafeStr_2890:Array;
      
      public function _SafeCls_1909()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2890 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_2890.push(new _SafeCls_2039(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get quests() : Array
      {
         return _SafeStr_2890;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1909 = "_-Hd"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2890 = "_-sV"
 */
