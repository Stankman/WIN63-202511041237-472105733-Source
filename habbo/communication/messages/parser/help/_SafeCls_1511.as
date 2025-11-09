package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1511 implements IMessageParser
   {
      
      private var _SafeStr_2252:Array = [];
      
      public function _SafeCls_1511()
      {
         super();
      }
      
      public function get callArray() : Array
      {
         return _SafeStr_2252;
      }
      
      public function get callCount() : int
      {
         return _SafeStr_2252.length;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2252 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2252 = [];
         var _loc3_:int = param1.readInteger();
         while(0 < _loc3_)
         {
            var _loc2_:Object = {};
            null.callId = param1.readString();
            null.timeStamp = param1.readString();
            null.message = param1.readString();
            _SafeStr_2252.push(null);
            _loc4_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1511 = "_-l1e"
 * @identifier _SafeStr_2252 = "_-n1g"
 */
