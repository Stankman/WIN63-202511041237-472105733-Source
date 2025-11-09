package com.sulake.habbo.catalog
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import com.sulake.habbo.catalog.viewer._SafeCls_6180;
   import com.sulake.habbo.catalog.viewer._SafeCls_6141;
   
   public interface _SafeCls_5979 extends _SafeCls_47
   {
      
      function get offerId() : int;
      
      function get priceInActivityPoints() : int;
      
      function get activityPointType() : int;
      
      function get priceInCredits() : int;
      
      function get priceInSilver() : int;
      
      function get priceInEmerald() : int;
      
      function get page() : _SafeCls_6075;
      
      function get priceType() : String;
      
      function get product() : _SafeCls_6006;
      
      function get productContainer() : _SafeCls_6180;
      
      function get gridItem() : _SafeCls_6141;
      
      function get localizationId() : String;
      
      function get bundlePurchaseAllowed() : Boolean;
      
      function get isRentOffer() : Boolean;
      
      function get giftable() : Boolean;
      
      function get pricingModel() : String;
      
      function set previewCallbackId(param1:int) : void;
      
      function get previewCallbackId() : int;
      
      function get clubLevel() : int;
      
      function get badgeCode() : String;
      
      function get extraChatStyleCode() : String;
      
      function get isSingleChatStyle() : Boolean;
      
      function set page(param1:_SafeCls_6075) : void;
      
      function get localizationName() : String;
      
      function get localizationDescription() : String;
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
 */
