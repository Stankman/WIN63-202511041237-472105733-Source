package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1380 implements IMessageParser
   {
      
      private var _tokenOffers:Vector.<_SafeCls_2007>;
      
      public function _SafeCls_1380()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _tokenOffers = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _tokenOffers = new Vector.<_SafeCls_2007>();
         var _loc3_:int = param1.readInteger();
         var _loc4_:int = 0;
         while(0 < _loc3_)
         {
            var _loc2_:_SafeCls_2007 = new _SafeCls_2007(param1);
            _tokenOffers.push(null);
            _loc4_++;
         }
         return true;
      }
      
      public function get tokenOffers() : Vector.<_SafeCls_2007>
      {
         return _tokenOffers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1380 = "_-b1Q"
 * @identifier _SafeCls_2007 = "_-020"
 */
