package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class CollectibleItemClaim
   {
      
      public static var _SafeStr_3759:int = 0;
      
      public static var _SafeStr_3863:int = 1;
      
      private var _SafeStr_3472:String;
      
      private var _SafeStr_2504:int;
      
      private var _SafeStr_3251:int;
      
      private var _status:int;
      
      public function CollectibleItemClaim(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_3472 = param1.readString();
         _SafeStr_2504 = param1.readInteger();
         _SafeStr_3251 = param1.readInteger();
         _status = param1.readShort();
      }
      
      public function get claimId() : String
      {
         return _SafeStr_3472;
      }
      
      public function get claimedAmount() : int
      {
         return _SafeStr_2504;
      }
      
      public function set claimedAmount(param1:int) : void
      {
         _SafeStr_2504 = param1;
      }
      
      public function get claimLimit() : int
      {
         return _SafeStr_3251;
      }
      
      public function get status() : int
      {
         return _status;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2504 = "_-v1U"
 * @identifier _SafeStr_3251 = "_-t1R"
 * @identifier _SafeStr_3472 = "_-GW"
 * @identifier _SafeStr_3759 = "_-pZ"
 * @identifier _SafeStr_3863 = "_-jT"
 */
