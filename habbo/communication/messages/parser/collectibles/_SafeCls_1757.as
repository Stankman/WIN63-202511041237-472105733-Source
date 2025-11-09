package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1757 implements IMessageParser
   {
      
      private var _SafeStr_2476:Array;
      
      public function _SafeCls_1757()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2476 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2476 = [];
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _SafeStr_2476.push(new _SafeCls_2088(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get nftStoreOffers() : Array
      {
         return _SafeStr_2476;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1757 = "_-q1o"
 * @identifier _SafeCls_2088 = "_-N1t"
 * @identifier _SafeStr_2476 = "_-41P"
 */
