package com.sulake.habbo.catalog.collectibles.tabs
{
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import com.sulake.habbo.catalog.viewer._SafeCls_6180;
   import com.sulake.habbo.catalog.viewer._SafeCls_6141;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2088;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2006;
   
   public class NftStorePurchaseOffer implements _SafeCls_5979
   {
      
      private var _SafeStr_8631:_SafeCls_2088;
      
      public function NftStorePurchaseOffer(param1:_SafeCls_2088)
      {
         super();
         _SafeStr_8631 = param1;
      }
      
      public function get offerId() : int
      {
         return 0;
      }
      
      public function get priceInActivityPoints() : int
      {
         return 0;
      }
      
      public function get activityPointType() : int
      {
         return 0;
      }
      
      public function get priceInCredits() : int
      {
         return 0;
      }
      
      public function get priceInSilver() : int
      {
         return 0;
      }
      
      public function get page() : _SafeCls_6075
      {
         return null;
      }
      
      public function get priceType() : String
      {
         return "price_type_silver";
      }
      
      public function get product() : _SafeCls_6006
      {
         return null;
      }
      
      public function get productContainer() : _SafeCls_6180
      {
         return null;
      }
      
      public function get gridItem() : _SafeCls_6141
      {
         return null;
      }
      
      public function get localizationId() : String
      {
         return _SafeStr_8631.productCode;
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
         return false;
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
      
      public function set page(param1:_SafeCls_6075) : void
      {
      }
      
      public function get localizationName() : String
      {
         return "";
      }
      
      public function get localizationDescription() : String
      {
         return "";
      }
      
      public function get productCode() : String
      {
         return _SafeStr_8631.productCode;
      }
      
      public function get priceInEmerald() : int
      {
         return _SafeStr_8631.emeraldPrice;
      }
      
      public function get productInfo() : _SafeCls_2006
      {
         return _SafeStr_8631.productInfo;
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function get extraChatStyleCode() : String
      {
         return "";
      }
      
      public function get isSingleChatStyle() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeCls_2088 = "_-N1t"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafeStr_8631 = "_-f0"
 */
