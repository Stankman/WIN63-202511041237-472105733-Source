package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1718 implements IMessageParser
   {
      
      private var _SafeStr_2492:Array;
      
      public function _SafeCls_1718()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2492 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2492 = [];
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _SafeStr_2492.push(new _SafeCls_2014(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get nftCollections() : Array
      {
         return _SafeStr_2492;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1718 = "_-Lh"
 * @identifier _SafeCls_2014 = "_-DT"
 * @identifier _SafeStr_2492 = "_-N20"
 */
