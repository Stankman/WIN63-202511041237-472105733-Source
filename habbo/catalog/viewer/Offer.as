package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   
   public class Offer implements _SafeCls_5979
   {
      
      public static const PRICING_MODEL_UNKNOWN:String = "pricing_model_unknown";
      
      public static const PRICING_MODEL_SINGLE:String = "pricing_model_single";
      
      public static const PRICING_MODEL_MULTI:String = "pricing_model_multi";
      
      public static const PRICING_MODEL_BUNDLE:String = "pricing_model_bundle";
      
      public static const PRICING_MODEL_FURNI:String = "pricing_model_furniture";
      
      public static const PRICE_TYPE_NONE:String = "price_type_none";
      
      public static const PRICE_TYPE_CREDITS:String = "price_type_credits";
      
      public static const PRICE_TYPE_ACTIVITYPOINTS:String = "price_type_activitypoints";
      
      public static const PRICE_TYPE_CREDITS_AND_ACTIVITYPOINTS:String = "price_type_credits_and_activitypoints";
      
      public static const PRICE_TYPE_SILVER:String = "price_type_silver";
      
      private var _SafeStr_7114:String;
      
      private var _SafeStr_7303:String;
      
      private var _offerId:int;
      
      private var _SafeStr_2950:String;
      
      private var _SafeStr_2785:int;
      
      private var _SafeStr_2696:int;
      
      private var _SafeStr_2645:int;
      
      private var _SafeStr_3132:int;
      
      private var _SafeStr_3191:Boolean;
      
      private var _SafeStr_10034:Boolean;
      
      private var _SafeStr_2607:_SafeCls_6075;
      
      private var _SafeStr_6825:_SafeCls_6180;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_3333:int = 0;
      
      private var _SafeStr_2786:String;
      
      private var _SafeStr_10010:String;
      
      private var _SafeStr_3320:Boolean = false;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_9631:Boolean;
      
      private var _SafeStr_8735:int;
      
      public function Offer(param1:int, param2:String, param3:Boolean, param4:int, param5:int, param6:int, param7:int, param8:Boolean, param9:int, param10:Vector.<_SafeCls_6006>, param11:Boolean, param12:HabboCatalog)
      {
         super();
         _offerId = param1;
         _SafeStr_2950 = param2;
         _SafeStr_10034 = param3;
         _SafeStr_2785 = param4;
         _SafeStr_2696 = param5;
         _SafeStr_2645 = param6;
         _SafeStr_3132 = param7;
         _SafeStr_3191 = param8;
         _SafeStr_3333 = param9;
         _SafeStr_3320 = param11;
         _catalog = param12;
         _SafeStr_9631 = param10.length == 1 && param10[0].productType == "chat_style" || param10.length == 2 && (param10[0].productType == "chat_style" && param10[1].productType == "b" || param10[0].productType == "b" && param10[1].productType == "chat_style");
         analyzePricingModel(param10);
         analyzePriceType();
         createProductContainer(param10);
         for each(var _loc13_ in param10)
         {
            if(_loc13_.productType == "b")
            {
               _SafeStr_2786 = _loc13_.extraParam;
               break;
            }
            if(!isSingleChatStyle && _loc13_.productType == "chat_style")
            {
               _SafeStr_10010 = _loc13_.extraParam;
               break;
            }
         }
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_3333;
      }
      
      public function get page() : _SafeCls_6075
      {
         return _SafeStr_2607;
      }
      
      public function set page(param1:_SafeCls_6075) : void
      {
         _SafeStr_2607 = param1;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get localizationId() : String
      {
         return _SafeStr_2950;
      }
      
      public function get priceInCredits() : int
      {
         return _SafeStr_2785;
      }
      
      public function get priceInActivityPoints() : int
      {
         return _SafeStr_2696;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_2645;
      }
      
      public function get priceInSilver() : int
      {
         return _SafeStr_3132;
      }
      
      public function get giftable() : Boolean
      {
         return _SafeStr_3191;
      }
      
      public function get productContainer() : _SafeCls_6180
      {
         return _SafeStr_6825;
      }
      
      public function get product() : _SafeCls_6006
      {
         return _SafeStr_6825 ? _SafeStr_6825.firstProduct : null;
      }
      
      public function get gridItem() : _SafeCls_6141
      {
         return _SafeStr_6825 as _SafeCls_6141;
      }
      
      public function get pricingModel() : String
      {
         return _SafeStr_7114;
      }
      
      public function get priceType() : String
      {
         return _SafeStr_7303;
      }
      
      public function get previewCallbackId() : int
      {
         return _SafeStr_8735;
      }
      
      public function set previewCallbackId(param1:int) : void
      {
         _SafeStr_8735 = param1;
      }
      
      public function get bundlePurchaseAllowed() : Boolean
      {
         return _SafeStr_3320;
      }
      
      public function get isRentOffer() : Boolean
      {
         return _SafeStr_10034;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _disposed = true;
         _offerId = 0;
         _SafeStr_2950 = "";
         _SafeStr_2785 = 0;
         _SafeStr_2696 = 0;
         _SafeStr_2645 = 0;
         _SafeStr_2607 = null;
         _catalog = null;
         if(_SafeStr_6825 != null)
         {
            _SafeStr_6825.dispose();
            _SafeStr_6825 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function createProductContainer(param1:Vector.<_SafeCls_6006>) : void
      {
         switch(_SafeStr_7114)
         {
            case "pricing_model_single":
               _SafeStr_6825 = new SingleProductContainer(this,param1,_catalog);
               break;
            case "pricing_model_multi":
               _SafeStr_6825 = new MultiProductContainer(this,param1,_catalog);
               break;
            case "pricing_model_bundle":
               _SafeStr_6825 = new BundleProductContainer(this,param1,_catalog);
               break;
            default:
               _SafeStr_6825 = new ProductContainer(this,param1,_catalog);
               _SafeCls_48.log("[Offer] Unknown pricing model" + _SafeStr_7114);
         }
      }
      
      private function analyzePricingModel(param1:Vector.<_SafeCls_6006>) : void
      {
         if(isSingleChatStyle)
         {
            _SafeStr_7114 = "pricing_model_single";
            return;
         }
         var _loc2_:Vector.<_SafeCls_6006> = Product.stripAddonProducts(param1);
         if(_loc2_.length == 1)
         {
            if(_loc2_[0].productCount == 1)
            {
               _SafeStr_7114 = "pricing_model_single";
            }
            else
            {
               _SafeStr_7114 = "pricing_model_multi";
            }
         }
         else if(_loc2_.length > 1)
         {
            _SafeStr_7114 = "pricing_model_bundle";
         }
         else
         {
            _SafeStr_7114 = "pricing_model_unknown";
         }
      }
      
      public function get isSingleChatStyle() : Boolean
      {
         return _SafeStr_9631;
      }
      
      private function analyzePriceType() : void
      {
         if(_SafeStr_2785 > 0 && _SafeStr_2696 > 0)
         {
            _SafeStr_7303 = "price_type_credits_and_activitypoints";
         }
         else if(_SafeStr_2785 > 0)
         {
            _SafeStr_7303 = "price_type_credits";
         }
         else if(_SafeStr_2696 > 0)
         {
            _SafeStr_7303 = "price_type_activitypoints";
         }
         else if(_SafeStr_3132 > 0)
         {
            _SafeStr_7303 = "price_type_silver";
         }
         else
         {
            _SafeStr_7303 = "price_type_none";
         }
      }
      
      public function clone() : Offer
      {
         var _loc4_:_SafeCls_5982 = null;
         var _loc2_:Product = null;
         var _loc5_:Vector.<_SafeCls_6006> = new Vector.<_SafeCls_6006>(0);
         var _loc6_:_SafeCls_6043 = _catalog.getProductData(localizationId);
         for each(var _loc3_ in _SafeStr_6825.products)
         {
            _loc4_ = _catalog.getFurnitureData(_loc3_.productClassId,_loc3_.productType);
            _loc2_ = new Product(_loc3_.productType,_loc3_.productClassId,_loc3_.extraParam,_loc3_.productCount,_loc6_,_loc4_,_catalog);
            _loc5_.push(_loc2_);
         }
         var _loc1_:Offer = new Offer(offerId,localizationId,isRentOffer,priceInCredits,priceInActivityPoints,activityPointType,priceInSilver,giftable,clubLevel,_loc5_,bundlePurchaseAllowed,_catalog);
         _loc1_.page = page;
         return _loc1_;
      }
      
      public function get badgeCode() : String
      {
         return _SafeStr_2786;
      }
      
      public function get extraChatStyleCode() : String
      {
         return _SafeStr_10010;
      }
      
      public function get localizationName() : String
      {
         var _loc1_:_SafeCls_6043 = _catalog.getProductData(_SafeStr_2950);
         return _loc1_ ? _loc1_.name : "${" + _SafeStr_2950 + "}";
      }
      
      public function get localizationDescription() : String
      {
         var _loc1_:_SafeCls_6043 = _catalog.getProductData(_SafeStr_2950);
         return _loc1_ ? _loc1_.description : "${" + _SafeStr_2950 + "}";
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
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafeStr_2607 = "_-W8"
 * @identifier _SafeStr_2645 = "_-K1s"
 * @identifier _SafeStr_2696 = "_-3o"
 * @identifier _SafeStr_2785 = "_-X1l"
 * @identifier _SafeStr_2786 = "_-t1d"
 * @identifier _SafeStr_2950 = "_-D1R"
 * @identifier _SafeStr_3132 = "_-Q14"
 * @identifier _SafeStr_3191 = "_-nS"
 * @identifier _SafeStr_3320 = "_-N15"
 * @identifier _SafeStr_3333 = "_-l1B"
 * @identifier _SafeStr_6825 = "_-01I"
 * @identifier _SafeStr_7114 = "_-A2i"
 * @identifier _SafeStr_7303 = "_-HZ"
 * @identifier _SafeStr_8735 = "_-Q1m"
 * @identifier _SafeStr_9631 = "_-12m"
 * @identifier _SafeStr_10010 = "_-FS"
 * @identifier _SafeStr_10034 = "_-Ln"
 */
