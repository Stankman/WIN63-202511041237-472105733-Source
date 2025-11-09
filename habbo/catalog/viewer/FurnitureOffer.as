package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   
   public class FurnitureOffer implements _SafeCls_5979
   {
      
      private var _SafeStr_6596:_SafeCls_5982;
      
      private var _SafeStr_8735:int;
      
      private var _SafeStr_2607:_SafeCls_6075;
      
      private var _SafeStr_6825:FurniProductContainer;
      
      private var _SafeStr_9363:Product;
      
      public function FurnitureOffer(param1:_SafeCls_5982, param2:HabboCatalog)
      {
         super();
         _SafeStr_6596 = param1;
         _SafeStr_6825 = new FurniProductContainer(this,new Vector.<_SafeCls_6006>(0),param2,_SafeStr_6596);
         _SafeStr_9363 = new Product(_SafeStr_6596.type,_SafeStr_6596.id,_SafeStr_6596.customParams,1,param2.getProductData(_SafeStr_6596.className),_SafeStr_6596,param2);
      }
      
      public function dispose() : void
      {
         _SafeStr_6596 = null;
         _SafeStr_2607 = null;
         _SafeStr_8735 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6596 == null;
      }
      
      public function get offerId() : int
      {
         return isRentOffer ? _SafeStr_6596.rentOfferId : _SafeStr_6596.purchaseOfferId;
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
      
      public function get page() : _SafeCls_6075
      {
         return _SafeStr_2607;
      }
      
      public function get priceType() : String
      {
         return "";
      }
      
      public function get productContainer() : _SafeCls_6180
      {
         return _SafeStr_6825;
      }
      
      public function get product() : _SafeCls_6006
      {
         return _SafeStr_9363;
      }
      
      public function get gridItem() : _SafeCls_6141
      {
         return _SafeStr_6825 as _SafeCls_6141;
      }
      
      public function get localizationId() : String
      {
         return "roomItem.name." + _SafeStr_6596.id;
      }
      
      public function get bundlePurchaseAllowed() : Boolean
      {
         return false;
      }
      
      public function get isRentOffer() : Boolean
      {
         return _SafeStr_6596.rentOfferId > -1 && !(_SafeStr_2607 != null && _SafeStr_2607.isBuilderPage);
      }
      
      public function get giftable() : Boolean
      {
         return false;
      }
      
      public function get pricingModel() : String
      {
         return "pricing_model_furniture";
      }
      
      public function set previewCallbackId(param1:int) : void
      {
         _SafeStr_8735 = param1;
      }
      
      public function get previewCallbackId() : int
      {
         return _SafeStr_8735;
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
         _SafeStr_2607 = param1;
      }
      
      public function get localizationName() : String
      {
         return _SafeStr_6596.localizedName;
      }
      
      public function get localizationDescription() : String
      {
         return _SafeStr_6596.description;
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
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafeStr_2607 = "_-W8"
 * @identifier _SafeStr_6596 = "_-v1B"
 * @identifier _SafeStr_6825 = "_-01I"
 * @identifier _SafeStr_8735 = "_-Q1m"
 * @identifier _SafeStr_9363 = "_-D23"
 */
