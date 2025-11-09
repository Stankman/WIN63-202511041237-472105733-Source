package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1655 implements IMessageParser
   {
      
      private var _SafeStr_2678:_SafeCls_2039;
      
      private var _SafeStr_3530:int;
      
      private var _SafeStr_3249:int;
      
      public function _SafeCls_1655()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2678 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:Boolean = param1.readBoolean();
         if(_loc2_)
         {
            _SafeStr_2678 = new _SafeCls_2039(param1);
            _SafeStr_3530 = param1.readInteger();
            _SafeStr_3249 = param1.readInteger();
         }
         return true;
      }
      
      public function get quest() : _SafeCls_2039
      {
         return _SafeStr_2678;
      }
      
      public function get easyQuestCount() : int
      {
         return _SafeStr_3530;
      }
      
      public function get hardQuestCount() : int
      {
         return _SafeStr_3249;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1655 = "_-2G"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2678 = "_-ct"
 * @identifier _SafeStr_3249 = "_-e1k"
 * @identifier _SafeStr_3530 = "_-828"
 */
