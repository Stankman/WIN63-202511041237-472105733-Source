package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1521 implements IMessageParser
   {
      
      private var _SafeStr_2564:String;
      
      private var _SafeStr_2422:Array;
      
      public function _SafeCls_1521()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2564 = null;
         _SafeStr_2422 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2564 = param1.readString();
         _SafeStr_2422 = [];
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _SafeStr_2422.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get quizCode() : String
      {
         return _SafeStr_2564;
      }
      
      public function get questionIds() : Array
      {
         return _SafeStr_2422;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1521 = "_-Y7"
 * @identifier _SafeStr_2422 = "_-A2S"
 * @identifier _SafeStr_2564 = "_-rC"
 */
