package com.sulake.habbo.catalog.purchase
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   
   public class PlacedObjectPurchaseData implements _SafeCls_47
   {
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_2537:int;
      
      private var _SafeStr_2585:int;
      
      private var _SafeStr_2982:String = "";
      
      private var _SafeStr_2146:int = 0;
      
      private var _SafeStr_2143:int = 0;
      
      private var _SafeStr_3136:int = 0;
      
      private var _offerId:int;
      
      private var _SafeStr_2732:int;
      
      private var _SafeStr_3737:_SafeCls_6043;
      
      private var _SafeStr_6596:_SafeCls_5982;
      
      private var _SafeStr_7690:String;
      
      public function PlacedObjectPurchaseData(param1:int, param2:int, param3:int, param4:String, param5:int, param6:int, param7:int, param8:_SafeCls_5979)
      {
         super();
         _SafeStr_2585 = param1;
         _SafeStr_2599 = param2;
         _SafeStr_2537 = param3;
         _SafeStr_2982 = param4;
         _SafeStr_2146 = param5;
         _SafeStr_2143 = param6;
         _SafeStr_3136 = param7;
         setOfferData(param8);
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
         _SafeStr_3737 = null;
         _SafeStr_6596 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function setOfferData(param1:_SafeCls_5979) : void
      {
         _offerId = param1.offerId;
         _SafeStr_2732 = param1.product.productClassId;
         _SafeStr_3737 = param1.product.productData;
         _SafeStr_6596 = param1.product.furnitureData;
         _SafeStr_7690 = param1.product.extraParam;
      }
      
      public function toString() : String
      {
         return [_SafeStr_2585,_SafeStr_2599,_SafeStr_2537,_SafeStr_2982,_SafeStr_2146,_SafeStr_2143,_SafeStr_3136,_offerId,_SafeStr_2732].toString();
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get wallLocation() : String
      {
         return _SafeStr_2982;
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
      
      public function get direction() : int
      {
         return _SafeStr_3136;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get productClassId() : int
      {
         return _SafeStr_2732;
      }
      
      public function get extraParameter() : String
      {
         return _SafeStr_7690;
      }
      
      public function get furniData() : _SafeCls_5982
      {
         return _SafeStr_6596;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_2732 = "_-G1T"
 * @identifier _SafeStr_2982 = "_-2Y"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_3737 = "_-I1N"
 * @identifier _SafeStr_6596 = "_-v1B"
 * @identifier _SafeStr_7690 = "_-E1d"
 */
