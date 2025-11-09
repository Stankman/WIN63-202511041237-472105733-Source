package com.sulake.habbo.catalog.targetedoffers.data
{
   import _SafePkg_168._SafeCls_2049;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import com.sulake.habbo.catalog.viewer._SafeCls_6180;
   import com.sulake.habbo.catalog.viewer._SafeCls_6141;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import flash.utils.getTimer;
   
   public class TargetedOffer extends _SafeCls_2049 implements _SafeCls_5979
   {
      
      public static const _SafeStr_10821:int = 10;
      
      public function TargetedOffer(param1:_SafeCls_2049 = null)
      {
         super(param1);
      }
      
      public function get offerId() : int
      {
         return 0;
      }
      
      public function get page() : _SafeCls_6075
      {
         return null;
      }
      
      public function set page(param1:_SafeCls_6075) : void
      {
      }
      
      public function get priceType() : String
      {
         return "";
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
         return "";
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
      
      public function get previewCallbackId() : int
      {
         return 0;
      }
      
      public function set previewCallbackId(param1:int) : void
      {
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
         return "";
      }
      
      public function get localizationDescription() : String
      {
         return "";
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function isExpired() : Boolean
      {
         return _expirationTime > 0 && getSecondsRemaining() <= 0;
      }
      
      public function getSecondsRemaining() : int
      {
         var _loc1_:uint = (_expirationTime - getTimer()) / 1000 - 10;
         return Math.max(0,_loc1_);
      }
      
      public function checkPurseBalance(param1:_SafeCls_5994, param2:int) : Boolean
      {
         if(!param1 || param1.credits < _SafeStr_2785 * param2)
         {
            return false;
         }
         if(param1.getActivityPointsForType(_SafeStr_2645) < _SafeStr_2696 * param2)
         {
            return false;
         }
         return true;
      }
      
      public function getLocalizedSubProductNames(param1:IHabboCatalog) : Vector.<String>
      {
         var _loc4_:_SafeCls_6043 = null;
         var _loc2_:Vector.<String> = new Vector.<String>(0);
         for each(var _loc3_ in _SafeStr_2393)
         {
            _loc4_ = param1.getProductData(_loc3_);
            _loc2_.push(_loc4_ ? _loc4_.name : _loc3_);
         }
         return _loc2_;
      }
      
      public function dispose() : void
      {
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
 * @identifier _SafeCls_2049 = "_-eq"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafeStr_2393 = "_-14"
 * @identifier _SafeStr_2645 = "_-K1s"
 * @identifier _SafeStr_2696 = "_-3o"
 * @identifier _SafeStr_2785 = "_-X1l"
 * @identifier _SafeStr_10821 = "_-DC"
 */
