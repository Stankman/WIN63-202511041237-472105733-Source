package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1525 implements IMessageParser
   {
      
      private var _SafeStr_2564:String;
      
      private var _questionIdsForWrongAnswers:Array;
      
      public function _SafeCls_1525()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2564 = null;
         _questionIdsForWrongAnswers = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2564 = param1.readString();
         _questionIdsForWrongAnswers = [];
         var _loc3_:int = param1.readInteger();
         var _loc2_:int = 0;
         while(0 < _loc3_)
         {
            _questionIdsForWrongAnswers.push(param1.readInteger());
            _loc2_++;
         }
         return true;
      }
      
      public function get quizCode() : String
      {
         return _SafeStr_2564;
      }
      
      public function get questionIdsForWrongAnswers() : Array
      {
         return _questionIdsForWrongAnswers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1525 = "_-hO"
 * @identifier _SafeStr_2564 = "_-rC"
 */
