package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1900 implements IMessageParser
   {
      
      private var _SafeStr_2625:int;
      
      private var _SafeStr_2669:int;
      
      private var _SafeStr_2374:Array;
      
      public function _SafeCls_1900()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2625 = -1;
         _SafeStr_2669 = -1;
         _SafeStr_2374 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2625 = param1.readInteger();
         _SafeStr_2669 = param1.readInteger();
         _SafeStr_2374 = [];
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _SafeStr_2374.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get winningVoteCode() : int
      {
         return _SafeStr_2625;
      }
      
      public function get ownVoteCode() : int
      {
         return _SafeStr_2669;
      }
      
      public function get finalStatus() : Array
      {
         return _SafeStr_2374;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1900 = "_-F2o"
 * @identifier _SafeStr_2374 = "_-r1y"
 * @identifier _SafeStr_2625 = "_-g1C"
 * @identifier _SafeStr_2669 = "_-G11"
 */
