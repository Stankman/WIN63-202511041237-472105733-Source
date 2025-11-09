package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer.widgets.BundleGridViewCatalogWidget;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import flash.display.BitmapData;
   
   public class Product extends ProductGridItem implements _SafeCls_6006, _SafeCls_5993
   {
      
      public static const EFFECT_CLASSID_NINJA_DISAPPEAR:int = 108;
      
      private var _SafeStr_2550:String;
      
      private var _SafeStr_2732:int;
      
      private var _SafeStr_2730:String;
      
      private var _SafeStr_2690:int;
      
      private var _SafeStr_3737:_SafeCls_6043;
      
      private var _SafeStr_6987:_SafeCls_5982;
      
      private var _SafeStr_9964:Boolean;
      
      private var _SafeStr_3128:int;
      
      private var _SafeStr_3463:int;
      
      private var _SafeStr_6825:_SafeCls_6180;
      
      public function Product(param1:String, param2:int, param3:String, param4:int, param5:_SafeCls_6043, param6:_SafeCls_5982, param7:HabboCatalog, param8:Boolean = false, param9:int = 0, param10:int = 0)
      {
         super(param7);
         _SafeStr_2550 = param1;
         _SafeStr_2732 = param2;
         _SafeStr_2730 = param3;
         _SafeStr_2690 = param4;
         _SafeStr_3737 = param5;
         _SafeStr_6987 = param6;
         _SafeStr_9964 = param8;
         _SafeStr_3128 = param9;
         _SafeStr_3463 = param10;
      }
      
      public static function stripAddonProducts(param1:Vector.<_SafeCls_6006>) : Vector.<_SafeCls_6006>
      {
         var _loc2_:* = null;
         if(param1.length == 1)
         {
            return param1;
         }
         var _loc3_:Vector.<_SafeCls_6006> = new Vector.<_SafeCls_6006>(0);
         for each(_loc2_ in param1)
         {
            if(_loc2_.productType != "b" && !(_loc2_.productType == "e" && _loc2_.productClassId == 108) && _loc2_.productType != "chat_style")
            {
               _loc3_.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      public function get productType() : String
      {
         return _SafeStr_2550;
      }
      
      public function get productClassId() : int
      {
         return _SafeStr_2732;
      }
      
      public function set extraParam(param1:String) : void
      {
         _SafeStr_2730 = param1;
      }
      
      public function get extraParam() : String
      {
         return _SafeStr_2730;
      }
      
      public function get productCount() : int
      {
         return _SafeStr_2690;
      }
      
      public function get productData() : _SafeCls_6043
      {
         return _SafeStr_3737;
      }
      
      public function get furnitureData() : _SafeCls_5982
      {
         return _SafeStr_6987;
      }
      
      public function get isUniqueLimitedItem() : Boolean
      {
         return _SafeStr_9964;
      }
      
      public function get uniqueLimitedItemSeriesSize() : int
      {
         return _SafeStr_3128;
      }
      
      public function get uniqueLimitedItemsLeft() : int
      {
         return _SafeStr_3463;
      }
      
      public function set uniqueLimitedItemsLeft(param1:int) : void
      {
         _SafeStr_3463 = param1;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_2550 = "";
         _SafeStr_2732 = 0;
         _SafeStr_2730 = "";
         _SafeStr_2690 = 0;
         _SafeStr_3737 = null;
         _SafeStr_6987 = null;
         if(catalog && catalog.sessionDataManager)
         {
            catalog.sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",onBadgeImageReady);
         }
         super.dispose();
      }
      
      public function initIcon(param1:_SafeCls_6180, param2:_SafeCls_5993 = null, param3:_SafeCls_4502 = null, param4:_SafeCls_5979 = null, param5:_SafeCls_6139 = null, param6:IStuffData = null, param7:Function = null) : BitmapData
      {
         var _loc10_:IRoomEngine = null;
         var _loc8_:_SafeCls_6123 = null;
         if(disposed)
         {
            return null;
         }
         var _loc9_:BitmapData = null;
         if(param2 == null)
         {
            param2 = this;
         }
         if(param1 is BundleGridViewCatalogWidget)
         {
            _loc10_ = (param1 as BundleGridViewCatalogWidget).offer.page.viewer.roomEngine;
         }
         else
         {
            _loc10_ = (param1 as ProductContainer).offer.page.viewer.roomEngine;
         }
         if(!_loc10_ || !catalog)
         {
            return null;
         }
         switch(_SafeStr_2550)
         {
            case "s":
               _loc8_ = _loc10_.getFurnitureIcon(productClassId,param2,null,param6);
               break;
            case "i":
               if(param4 && _SafeStr_6987)
               {
                  var _loc11_:String = "";
                  switch(_SafeStr_6987.className)
                  {
                     case "floor":
                        _loc11_ = ["th",_SafeStr_6987.className,param4.product.extraParam].join("_");
                        break;
                     case "wallpaper":
                        _loc11_ = ["th","wall",param4.product.extraParam].join("_");
                        break;
                     case "landscape":
                        _loc11_ = ["th",_SafeStr_6987.className,param4.product.extraParam.replace(".","_"),"001"].join("_");
                        break;
                     default:
                        _loc8_ = _loc10_.getWallItemIcon(productClassId,param2,_SafeStr_2730);
                  }
                  catalog.setImageFromAsset(param5,null,param7);
                  break;
               }
               _loc8_ = _loc10_.getWallItemIcon(productClassId,param2,_SafeStr_2730);
               break;
            case "e":
               _loc9_ = catalog.getPixelEffectIcon(productClassId);
               if(param2 == this)
               {
                  this.setIconImage(_loc9_,true);
               }
               break;
            case "h":
               _loc9_ = catalog.getSubscriptionProductIcon(productClassId);
               break;
            case "b":
               catalog.sessionDataManager.events.addEventListener("BIRE_BADGE_IMAGE_READY",onBadgeImageReady);
               _loc9_ = catalog.sessionDataManager.getBadgeImage(_SafeStr_2730);
               _SafeStr_6825 = param1;
               break;
            case "r":
               _loc9_ = renderAvatarImage(_SafeStr_2730,param3);
               setIconImage(_loc9_,false);
               break;
            case "chat_style":
               _loc9_ = catalog.freeFlowChat.chatStyleLibrary.getStyle(int(_SafeStr_2730)).selectorPreview.clone();
               break;
            default:
               _SafeCls_48.log("[Product] Can not yet handle this type of product: " + productType);
         }
         if(_loc8_ != null)
         {
            _loc9_ = _loc8_.data;
            if(param2 == this)
            {
               this.setIconImage(_loc9_,true);
            }
         }
         return _loc9_;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(!disposed)
         {
            setIconImage(param2,true);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function onBadgeImageReady(param1:BadgeImageReadyEvent) : void
      {
         if(!disposed)
         {
            if(_SafeStr_2550 == "b" && param1.badgeId == _SafeStr_2730)
            {
               ProductGridItem(_SafeStr_6825).setIconImage(param1.badgeImage,false);
               if(catalog && catalog.sessionDataManager)
               {
                  catalog.sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",onBadgeImageReady);
               }
            }
         }
      }
      
      public function get isColorable() : Boolean
      {
         if(_SafeStr_6987 && _SafeStr_6987.fullName)
         {
            return _SafeStr_6987.fullName.indexOf("*") != -1;
         }
         return false;
      }
      
      override public function set view(param1:_SafeCls_5986) : void
      {
         if(!param1)
         {
            return;
         }
         super.view = param1;
         if(_SafeStr_2690 > 1)
         {
            var _loc2_:_SafeCls_5959 = _SafeStr_6543.findChildByName("multiContainer");
            var _loc3_:ITextWindow = _SafeStr_6543.findChildByName("multiCounter") as ITextWindow;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafeStr_2550 = "_-V1U"
 * @identifier _SafeStr_2690 = "_-12v"
 * @identifier _SafeStr_2730 = "_-A2G"
 * @identifier _SafeStr_2732 = "_-G1T"
 * @identifier _SafeStr_3128 = "_-7t"
 * @identifier _SafeStr_3463 = "_-91g"
 * @identifier _SafeStr_3737 = "_-I1N"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6825 = "_-01I"
 * @identifier _SafeStr_6987 = "_-v1w"
 * @identifier _SafeStr_9964 = "_-Nu"
 */
