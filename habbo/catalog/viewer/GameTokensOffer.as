package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.catalog._SafeCls_5979;
   
   public class GameTokensOffer implements _SafeCls_5979, _SafeCls_47
   {
      
      private var _offerId:int;
      
      private var _SafeStr_2950:String;
      
      private var _SafeStr_2785:int;
      
      private var _SafeStr_2696:int;
      
      private var _SafeStr_2645:int;
      
      public function GameTokensOffer(param1:int, param2:String, param3:int, param4:int, param5:int)
      {
         super();
         _offerId = param1;
         _SafeStr_2950 = param2;
         _SafeStr_2785 = param3;
         _SafeStr_2696 = param4;
         _SafeStr_2645 = param5;
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get priceInActivityPoints() : int
      {
         return _SafeStr_2696;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_2645;
      }
      
      public function get priceInCredits() : int
      {
         return _SafeStr_2785;
      }
      
      public function get page() : _SafeCls_6075
      {
         return null;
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
         return _SafeStr_2950;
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
      
      public function get extraChatStyleCode() : String
      {
         return "";
      }
      
      public function get isSingleChatStyle() : Boolean
      {
         return false;
      }
      
      public function set page(param1:_SafeCls_6075) : void
      {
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
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafeStr_2645 = "_-K1s"
 * @identifier _SafeStr_2696 = "_-3o"
 * @identifier _SafeStr_2785 = "_-X1l"
 * @identifier _SafeStr_2950 = "_-D1R"
 */
