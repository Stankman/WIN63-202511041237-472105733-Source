package com.sulake.habbo.catalog.club
{
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import com.sulake.habbo.catalog.viewer._SafeCls_6180;
   import com.sulake.habbo.catalog.viewer._SafeCls_6141;
   
   public class ClubBuyOfferData implements _SafeCls_5979
   {
      
      private var _offerId:int;
      
      private var _SafeStr_2574:String;
      
      private var _SafeStr_3414:int;
      
      private var _SafeStr_3684:int;
      
      private var _SafeStr_3622:int;
      
      private var _SafeStr_3661:Boolean;
      
      private var _SafeStr_3033:int;
      
      private var _SafeStr_3382:int;
      
      private var _SafeStr_2607:_SafeCls_6075;
      
      private var _SafeStr_2756:int;
      
      private var _month:int;
      
      private var _SafeStr_3445:int;
      
      private var _SafeStr_7690:String;
      
      private var _SafeStr_9572:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_3623:int;
      
      private var _SafeStr_3191:Boolean;
      
      public function ClubBuyOfferData(param1:int, param2:String, param3:int, param4:int, param5:int, param6:Boolean, param7:int, param8:int, param9:int, param10:int, param11:int, param12:int, param13:Boolean = false)
      {
         super();
         _offerId = param1;
         _SafeStr_2574 = param2;
         _SafeStr_3414 = param3;
         _SafeStr_3684 = param4;
         _SafeStr_3622 = param5;
         _SafeStr_3661 = param6;
         _SafeStr_3033 = param7;
         _SafeStr_3623 = param8;
         _SafeStr_3382 = param9;
         _SafeStr_2756 = param10;
         _month = param11;
         _SafeStr_3445 = param12;
         _SafeStr_3191 = param13;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_2607 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get extraParameter() : String
      {
         return _SafeStr_7690;
      }
      
      public function set extraParameter(param1:String) : void
      {
         _SafeStr_7690 = param1;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get productCode() : String
      {
         return _SafeStr_2574;
      }
      
      public function get priceCredits() : int
      {
         return _SafeStr_3414;
      }
      
      public function get vip() : Boolean
      {
         return _SafeStr_3661;
      }
      
      public function get months() : int
      {
         return _SafeStr_3033;
      }
      
      public function get daysLeftAfterPurchase() : int
      {
         return _SafeStr_3382;
      }
      
      public function get year() : int
      {
         return _SafeStr_2756;
      }
      
      public function get month() : int
      {
         return _month;
      }
      
      public function get day() : int
      {
         return _SafeStr_3445;
      }
      
      public function get isGiftable() : Boolean
      {
         return _SafeStr_3191;
      }
      
      public function get priceInActivityPoints() : int
      {
         return _SafeStr_3684;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_3622;
      }
      
      public function get priceInCredits() : int
      {
         return _SafeStr_3414;
      }
      
      public function get page() : _SafeCls_6075
      {
         return _SafeStr_2607;
      }
      
      public function get priceType() : String
      {
         return "price_type_credits";
      }
      
      public function get productContainer() : _SafeCls_6180
      {
         return null;
      }
      
      public function get product() : _SafeCls_6006
      {
         return productContainer ? productContainer.firstProduct : null;
      }
      
      public function get gridItem() : _SafeCls_6141
      {
         return null;
      }
      
      public function get localizationId() : String
      {
         return _SafeStr_2574;
      }
      
      public function set page(param1:_SafeCls_6075) : void
      {
         _SafeStr_2607 = param1;
      }
      
      public function get upgradeHcPeriodToVip() : Boolean
      {
         return _SafeStr_9572;
      }
      
      public function set upgradeHcPeriodToVip(param1:Boolean) : void
      {
         _SafeStr_9572 = param1;
      }
      
      public function get extraDays() : int
      {
         return _SafeStr_3623;
      }
      
      public function get bundlePurchaseAllowed() : Boolean
      {
         return false;
      }
      
      public function get isRentOffer() : Boolean
      {
         return false;
      }
      
      public function get giftable() : Boolean
      {
         return _SafeStr_3191;
      }
      
      public function get pricingModel() : String
      {
         return "";
      }
      
      public function set previewCallbackId(param1:int) : void
      {
      }
      
      public function get previewCallbackId() : int
      {
         return 0;
      }
      
      public function get clubLevel() : int
      {
         return 0;
      }
      
      public function get badgeCode() : String
      {
         return "";
      }
      
      public function get extraChatStyleCode() : String
      {
         return "";
      }
      
      public function get isSingleChatStyle() : Boolean
      {
         return false;
      }
      
      public function get localizationName() : String
      {
         return "${" + localizationId + "}";
      }
      
      public function get localizationDescription() : String
      {
         return "${" + localizationId + "}";
      }
      
      public function get priceInSilver() : int
      {
         return -1;
      }
      
      public function get priceInEmerald() : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafeStr_2574 = "_-32J"
 * @identifier _SafeStr_2607 = "_-W8"
 * @identifier _SafeStr_2756 = "_-d1t"
 * @identifier _SafeStr_3033 = "_-T1n"
 * @identifier _SafeStr_3191 = "_-nS"
 * @identifier _SafeStr_3382 = "_-N2x"
 * @identifier _SafeStr_3414 = "_-r1I"
 * @identifier _SafeStr_3445 = "_-gD"
 * @identifier _SafeStr_3622 = "_-c1S"
 * @identifier _SafeStr_3623 = "_-N1y"
 * @identifier _SafeStr_3661 = "_-o4"
 * @identifier _SafeStr_3684 = "_-x1j"
 * @identifier _SafeStr_7690 = "_-E1d"
 * @identifier _SafeStr_9572 = "_-L25"
 */
