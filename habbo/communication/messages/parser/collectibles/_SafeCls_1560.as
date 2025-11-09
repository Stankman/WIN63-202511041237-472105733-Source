package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1560 implements IMessageParser
   {
      
      private var _SafeStr_2316:String;
      
      private var _SafeStr_2318:Array;
      
      public function _SafeCls_1560()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2316 = null;
         _SafeStr_2318 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2316 = param1.readString();
         _SafeStr_2318 = [];
         if(_SafeStr_2316 != "")
         {
            _SafeStr_2318.push(_SafeStr_2316);
         }
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _SafeStr_2318.push(param1.readString());
            _loc3_++;
         }
         return true;
      }
      
      public function get walletAddresses() : Array
      {
         return _SafeStr_2318;
      }
      
      public function get stardustWalletAddress() : String
      {
         return _SafeStr_2316;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1560 = "_-B2v"
 * @identifier _SafeStr_2316 = "_-v1t"
 * @identifier _SafeStr_2318 = "_-Zu"
 */
