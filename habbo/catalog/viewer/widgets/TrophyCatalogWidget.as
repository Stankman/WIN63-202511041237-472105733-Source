package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6253;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColourIndexEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColoursEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.TextInputEvent;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.net.URLRequest;
   
   public class TrophyCatalogWidget extends CatalogWidget implements _SafeCls_6184, _SafeCls_5993
   {
      
      private static const gold:int = 16763904;
      
      private static const silver:int = 13421772;
      
      private static const bronze:int = 13395456;
      
      private var _SafeStr_3030:_SafeCls_6139;
      
      private var _trophyOffers:_SafeCls_58;
      
      private var _SafeStr_6869:int = 0;
      
      private var _SafeStr_7493:String = "g";
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7157:_SafeCls_5959;
      
      public function TrophyCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(_trophyOffers != null)
         {
            _trophyOffers.dispose();
         }
         _trophyOffers = null;
         _catalog = null;
         _SafeStr_7157 = null;
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_3030 = window.findChildByName("ctlg_teaserimg_1") as _SafeCls_6139;
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         events.addEventListener("COLOUR_INDEX",onColourIndex);
         events.addEventListener("TEXT_INPUT",onTextInput);
         var _loc5_:_SafeCls_6112 = window.findChildByName("ctlg_nextmodel_button") as _SafeCls_6112;
         var _loc4_:_SafeCls_6112 = window.findChildByName("ctlg_prevmodel_button") as _SafeCls_6112;
         if(_loc5_ != null)
         {
            _loc5_.addEventListener("WME_CLICK",onClickNext);
         }
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onClickPrev);
         }
         _trophyOffers = new _SafeCls_58();
         var _loc1_:Offer = null;
         for each(_loc1_ in page.offers)
         {
            var _loc7_:String = getBaseNameFromProduct(_loc1_.localizationId);
            var _loc6_:String = getTrophyTypeFromProduct(_loc1_.localizationId);
            if(_trophyOffers.getValue(null) == null)
            {
               _trophyOffers.add(null,new _SafeCls_58());
            }
            var _loc2_:_SafeCls_58 = _trophyOffers.getValue(null) as _SafeCls_58;
            null.add(null,_loc1_);
         }
         if(page.offers.length == 1)
         {
            _loc5_.visible = _loc4_.visible = false;
            if(page.offers[0].product.isColorable == false)
            {
               if(_SafeCls_5986(window.parent))
               {
                  var _loc3_:_SafeCls_5986 = _SafeCls_5986(window.parent).findChildByName("colourGridWidget") as _SafeCls_5986;
               }
            }
         }
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         return true;
      }
      
      private function onWidgetsInitialized(param1:CatalogWidgetEvent) : void
      {
         var _loc3_:Offer = null;
         var _loc4_:Array = [];
         _loc4_.push(16763904);
         _loc4_.push(13421772);
         _loc4_.push(13395456);
         var _loc2_:_SafeCls_58 = _trophyOffers.getWithIndex(_SafeStr_6869);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.getValue(_SafeStr_7493);
            if(_loc3_ == null)
            {
               _loc3_ = _loc2_.getWithIndex(0);
            }
            if(_loc3_ != null)
            {
               events.dispatchEvent(new SelectProductEvent(_loc3_));
            }
         }
         events.dispatchEvent(new CatalogWidgetColoursEvent(_loc4_,"ctlg_clr_40x32_1","ctlg_clr_40x32_2","ctlg_clr_40x32_3"));
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         var _loc5_:BitmapData = null;
         var _loc3_:_SafeCls_6006 = null;
         var _loc4_:_SafeCls_6123 = null;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5979 = param1.offer;
         var _loc6_:_SafeCls_6043 = page.viewer.catalog.getProductData(_loc2_.localizationId);
         if(_SafeCls_6253.hasProductImage(_loc2_.localizationId))
         {
            setPreviewFromAsset(_SafeCls_6253.PRODUCT_IMAGES[_loc2_.localizationId]);
         }
         else
         {
            _loc3_ = _loc2_.product;
            _loc4_ = page.viewer.roomEngine.getFurnitureImage(_loc3_.productClassId,new Vector3d(2,0,0),64,this,0,_loc3_.extraParam);
            _loc2_.previewCallbackId = _loc4_.id;
            if(_loc4_ != null)
            {
               _loc5_ = _loc4_.data;
            }
            setPreviewImage(_loc5_,true);
         }
         _SafeStr_7157 = _catalog.utils.showPriceOnProduct(_loc2_,_window,_SafeStr_7157,_SafeStr_3030,0,false,0);
      }
      
      private function onColourIndex(param1:CatalogWidgetColourIndexEvent) : void
      {
         var _loc3_:Offer = null;
         if(param1.index == 0)
         {
            _SafeStr_7493 = "g";
         }
         if(param1.index == 1)
         {
            _SafeStr_7493 = "s";
         }
         if(param1.index == 2)
         {
            _SafeStr_7493 = "b";
         }
         var _loc2_:_SafeCls_58 = _trophyOffers.getWithIndex(_SafeStr_6869);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.getValue(_SafeStr_7493);
            if(_loc3_ == null)
            {
               _loc3_ = _loc2_.getWithIndex(0);
            }
            if(_loc3_ != null)
            {
               events.dispatchEvent(new SelectProductEvent(_loc3_));
            }
         }
         _SafeStr_7157 = _catalog.utils.showPriceOnProduct(_loc3_,_window,_SafeStr_7157,_SafeStr_3030,0,false,0);
      }
      
      public function onTextInput(param1:TextInputEvent) : void
      {
         events.dispatchEvent(new SetExtraPurchaseParameterEvent(param1.text));
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed || page == null || page.offers == null)
         {
            return;
         }
         for each(var _loc3_ in page.offers)
         {
            if(_loc3_.previewCallbackId == param1)
            {
               _loc3_.previewCallbackId = 0;
               setPreviewImage(param2,true);
               break;
            }
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function getBaseNameFromProduct(param1:String) : String
      {
         var _loc2_:String = getTrophyTypeFromProduct(param1);
         if(_loc2_.length > 0)
         {
            return param1.slice(0,param1.length - 1 - _loc2_.length);
         }
         return param1;
      }
      
      private function getTrophyTypeFromProduct(param1:String) : String
      {
         var _loc3_:int = int(param1.indexOf("prizetrophy_2011_"));
         if(_loc3_ != -1)
         {
            return "";
         }
         var _loc2_:int = param1.lastIndexOf("_") + 1;
         if(_loc2_ <= 0)
         {
            return "";
         }
         var _loc4_:String = param1.substr(_loc2_);
         if(_loc4_.length > 1 || _loc4_ != "g" && _loc4_ != "s" && _loc4_ != "b")
         {
            return "";
         }
         return _loc4_;
      }
      
      private function onClickNext(param1:WindowMouseEvent) : void
      {
         _SafeStr_6869 = _SafeStr_6869 + 1;
         if(_SafeStr_6869 >= _trophyOffers.length)
         {
            _SafeStr_6869 = 0;
         }
         var _loc2_:_SafeCls_58 = _trophyOffers.getWithIndex(_SafeStr_6869);
         if(_loc2_ != null)
         {
            var _loc3_:Offer = _loc2_.getValue(_SafeStr_7493);
            _loc3_ = _loc2_.getWithIndex(0);
         }
      }
      
      private function onClickPrev(param1:WindowMouseEvent) : void
      {
         _SafeStr_6869 = _SafeStr_6869 - 1;
         if(_SafeStr_6869 < 0)
         {
            _SafeStr_6869 = _trophyOffers.length - 1;
         }
         var _loc2_:_SafeCls_58 = _trophyOffers.getWithIndex(_SafeStr_6869);
         if(_loc2_ != null)
         {
            var _loc3_:Offer = _loc2_.getValue(_SafeStr_7493);
            _loc3_ = _loc2_.getWithIndex(0);
         }
      }
      
      private function setPreviewImage(param1:BitmapData, param2:Boolean) : void
      {
         var _loc3_:Point = null;
         if(!window.disposed && _SafeStr_3030 != null)
         {
            if(param1 == null)
            {
               param1 = new BitmapData(1,1);
               param2 = true;
            }
            if(_SafeStr_3030.bitmap == null)
            {
               _SafeStr_3030.bitmap = new BitmapData(_SafeStr_3030.width,_SafeStr_3030.height,true,16777215);
            }
            _SafeStr_3030.bitmap.fillRect(_SafeStr_3030.bitmap.rect,16777215);
            _loc3_ = new Point((_SafeStr_3030.width - param1.width) / 2,(_SafeStr_3030.height - param1.height) / 2);
            _SafeStr_3030.bitmap.copyPixels(param1,param1.rect,_loc3_,null,null,true);
            _SafeStr_3030.invalidate();
         }
         if(param2 && param1 != null)
         {
            param1.dispose();
         }
      }
      
      private function setPreviewFromAsset(param1:String) : void
      {
         var _loc2_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc2_ == null)
         {
            retrievePreviewAsset(param1);
            return;
         }
         setPreviewImage(_loc2_.content as BitmapData,false);
      }
      
      private function retrievePreviewAsset(param1:String) : void
      {
         var _loc4_:String = page.viewer.catalog.imageGalleryHost + param1 + ".gif";
         _SafeCls_48.log("[TrophyCatalogWidget] Retrieve Product Preview Asset: " + _loc4_);
         var _loc2_:URLRequest = new URLRequest(_loc4_);
         var _loc3_:AssetLoaderStruct = page.viewer.catalog.assets.loadAssetFromFile(param1,_loc2_,"image/gif");
         _loc3_.addEventListener("AssetLoaderEventComplete",onPreviewImageReady);
      }
      
      private function onPreviewImageReady(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ != null)
         {
            setPreviewFromAsset(_loc2_.assetName);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeCls_6253 = "_-Z1C"
 * @identifier _SafeStr_3030 = "_-a18"
 * @identifier _SafeStr_6869 = "_-q14"
 * @identifier _SafeStr_7157 = "_-db"
 * @identifier _SafeStr_7493 = "_-tK"
 */
