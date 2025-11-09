package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2005
   {
      
      private var _SafeStr_3472:String;
      
      private var _status:int;
      
      private var _SafeStr_2504:int;
      
      private var _SafeStr_3251:int;
      
      private var _SafeStr_3459:Number;
      
      private var _SafeStr_3144:Number;
      
      private var _SafeStr_3454:Number;
      
      private var _SafeStr_3348:Number;
      
      private var _SafeStr_3450:String;
      
      private var _SafeStr_2574:String;
      
      private var _SafeStr_3401:String;
      
      private var _SafeStr_3374:_SafeCls_2095;
      
      public function _SafeCls_2005(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_3472 = param1.readString();
         _status = param1.readInteger();
         _SafeStr_2504 = param1.readInteger();
         _SafeStr_3251 = param1.readInteger();
         _SafeStr_3459 = param1.readLong();
         _SafeStr_3144 = param1.readLong();
         _SafeStr_3454 = param1.readLong();
         _SafeStr_3348 = param1.readLong();
         _SafeStr_3450 = param1.readString();
         _SafeStr_2574 = param1.readString();
         _SafeStr_3401 = param1.readString();
         _SafeStr_3374 = new _SafeCls_2095(param1);
      }
      
      public function get claimId() : String
      {
         return _SafeStr_3472;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get claimedAmount() : int
      {
         return _SafeStr_2504;
      }
      
      public function get claimLimit() : int
      {
         return _SafeStr_3251;
      }
      
      public function get validFrom() : Number
      {
         return _SafeStr_3459;
      }
      
      public function get validTo() : Number
      {
         return _SafeStr_3144;
      }
      
      public function get createdAt() : Number
      {
         return _SafeStr_3454;
      }
      
      public function get updatedAt() : Number
      {
         return _SafeStr_3348;
      }
      
      public function get collection() : String
      {
         return _SafeStr_3450;
      }
      
      public function get productCode() : String
      {
         return _SafeStr_2574;
      }
      
      public function get wallet() : String
      {
         return _SafeStr_3401;
      }
      
      public function get claimItem() : _SafeCls_2095
      {
         return _SafeStr_3374;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2005 = "_-F2s"
 * @identifier _SafeCls_2095 = "_-N1n"
 * @identifier _SafeStr_2504 = "_-v1U"
 * @identifier _SafeStr_2574 = "_-32J"
 * @identifier _SafeStr_3144 = "_-e1I"
 * @identifier _SafeStr_3251 = "_-t1R"
 * @identifier _SafeStr_3348 = "_-N1A"
 * @identifier _SafeStr_3374 = "_-t1C"
 * @identifier _SafeStr_3401 = "_-k4"
 * @identifier _SafeStr_3450 = "_-qq"
 * @identifier _SafeStr_3454 = "_-nW"
 * @identifier _SafeStr_3459 = "_-k1j"
 * @identifier _SafeStr_3472 = "_-GW"
 */
