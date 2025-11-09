package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6051;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar.animation.ISpriteDataContainer;
   import com.sulake.habbo.avatar.animation._SafeCls_6150;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer.BundleProductContainer;
   import com.sulake.habbo.catalog.viewer.ProductDisplayWrapper;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6253;
   import com.sulake.habbo.catalog.viewer._SafeCls_6078;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBundleDisplayExtraInfoEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetRoomPreviewerStuffDataEvent;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets._SafeCls_6025;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.net.URLRequest;
   
   public class ProductViewCatalogWidget extends CatalogWidget implements _SafeCls_6184, _SafeCls_5993, _SafeCls_6078
   {
      
      private static const WALL_PAPER:int = 2;
      
      private static const _SafeStr_10425:int = 3;
      
      private static const LANDSCAPE:int = 4;
      
      private var _SafeStr_8961:BitmapData;
      
      private var _productName:_SafeCls_5959;
      
      private var _SafeStr_2639:_SafeCls_5959;
      
      private var _SafeStr_3030:_SafeCls_6139;
      
      private var _SafeStr_6771:_SafeCls_5986;
      
      private var _SafeStr_7257:_SafeCls_6062;
      
      private var _SafeStr_8873:_SafeCls_6025;
      
      private var _SafeStr_7025:_SafeCls_6051;
      
      private var _previewOffset:Point;
      
      private var _bundleGrid:IItemGridWindow;
      
      protected var _gridItemLayout:XML;
      
      private var _SafeStr_9551:Array;
      
      private var _overrideStuffData:IStuffData;
      
      private var _SafeStr_8520:SelectProductEvent = null;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7157:_SafeCls_5959;
      
      private var _SafeStr_8847:Boolean = true;
      
      private var _SafeStr_9990:Boolean = false;
      
      private var _SafeStr_9401:Boolean = true;
      
      private var _offer:_SafeCls_5979;
      
      private var _SafeStr_8021:Boolean;
      
      public function ProductViewCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      private static function ninjaEffectBundled(param1:SelectProductEvent) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_6006 = null;
         var _loc4_:Boolean = false;
         if(param1.offer.productContainer.products.length == 2)
         {
            _loc3_ = 0;
            while(_loc3_ < 2)
            {
               _loc2_ = param1.offer.productContainer.products[_loc3_];
               if(_loc2_.productType == "e" && _loc2_.productClassId == 108)
               {
                  _loc4_ = true;
               }
               _loc3_++;
            }
         }
         return _loc4_;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            events.removeEventListener("SELECT_PRODUCT",onPreviewProduct);
            events.removeEventListener("CWE_SET_PREVIEWER_STUFFDATA",onStuffDataSet);
            events.removeEventListener("CWSE_VALUE_CHANGED",onSpinnerEvent);
            events.removeEventListener("TOTAL_PRICE_WIDGET_INITIALIZED",onTotalPriceWidgetInitialized);
            _catalog = null;
            _SafeStr_7157 = null;
            super.dispose();
            _SafeStr_8961 = null;
            _SafeStr_6771 = null;
            _SafeStr_7257 = null;
            _SafeStr_8873 = null;
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("productViewWidget");
         if(!_isEmbedded)
         {
            _window.getChildAt(0).width = _window.width;
            _window.getChildAt(0).height = _window.height;
         }
         if(_window.tags.indexOf("2X") > -1)
         {
         }
         _SafeStr_9401 = _window.tags.indexOf("NO_ROOM_CANVAS") == -1;
         _SafeStr_7157 = null;
         _productName = _window.findChildByName("ctlg_product_name");
         _productName.caption = "";
         _SafeStr_2639 = _window.findChildByName("ctlg_description");
         _SafeStr_2639.caption = "";
         (_productName as ITextWindow).textColor = 0;
         (_SafeStr_2639 as ITextWindow).textColor = 0;
         _SafeStr_3030 = _window.findChildByName("ctlg_teaserimg_1") as _SafeCls_6139;
         _SafeStr_6771 = _window.findChildByName("room_canvas_container") as _SafeCls_5986;
         if(_SafeStr_6771 != null)
         {
            _SafeStr_6771.visible = false;
            _SafeStr_7025 = _SafeStr_6771.findChildByName("room_canvas") as _SafeCls_6051;
            var _loc4_:RoomPreviewer = (page.viewer.catalog as HabboCatalog).roomPreviewer;
            if(_SafeStr_7025 != null && null != null)
            {
               _SafeStr_6771.procedure = roomCanvasContainerProcedure;
               null.disableUpdate = false;
               null.reset(false);
               var _loc3_:DisplayObject = null.getRoomCanvas(_SafeStr_7025.width,_SafeStr_7025.height);
            }
            else
            {
               _SafeStr_6771 = null;
               _SafeStr_7025 = null;
            }
         }
         _SafeStr_7257 = _window.findChildByName("product_image_widget") as _SafeCls_6062;
         if(_SafeStr_7257 != null)
         {
            _SafeStr_8873 = _SafeStr_7257.widget as _SafeCls_6025;
            _SafeStr_7257.visible = false;
         }
         _previewOffset = new Point(_SafeStr_3030.x,_SafeStr_3030.y);
         _bundleGrid = _window.findChildByName("bundleGrid") as IItemGridWindow;
         if(_bundleGrid == null)
         {
            _SafeCls_48.log("[Product View Catalog Widget] Bundle Grid not initialized!");
         }
         var _loc2_:XmlAsset = page.viewer.catalog.assets.getAssetByName("gridItem") as XmlAsset;
         _gridItemLayout = _loc2_.content as XML;
         var _loc1_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName("ctlg_dyndeal_background") as BitmapDataAsset;
         _SafeStr_8961 = _loc1_.content as BitmapData;
         events.addEventListener("SELECT_PRODUCT",onPreviewProduct);
         events.addEventListener("CWE_SET_PREVIEWER_STUFFDATA",onStuffDataSet);
         events.addEventListener("CWSE_VALUE_CHANGED",onSpinnerEvent);
         events.addEventListener("TOTAL_PRICE_WIDGET_INITIALIZED",onTotalPriceWidgetInitialized);
         return true;
      }
      
      private function roomCanvasContainerProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         switch(param1.type)
         {
            case "WME_CLICK":
               if(_catalog.roomPreviewer != null)
               {
                  _catalog.roomPreviewer.changeRoomObjectState();
               }
               break;
            case "WME_UP":
            case "WME_OVER":
               _SafeStr_8021 = false;
               break;
            case "WME_DOWN":
               _SafeStr_8021 = true;
               break;
            case "WME_OUT":
               if(_SafeStr_8021)
               {
                  if(_catalog.isDraggable(_offer))
                  {
                     _catalog.requestSelectedItemToMover(this,_offer);
                  }
               }
               _SafeStr_8021 = false;
         }
      }
      
      private function onPreviewProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_8520 = param1;
         removeEffectSprites();
         var _loc14_:_SafeCls_5979;
         _offer = _loc14_ = param1.offer;
         if(_bundleGrid != null)
         {
            _bundleGrid.visible = false;
            _bundleGrid.destroyGridItems();
         }
         _productName.caption = _loc14_.localizationName;
         _SafeStr_2639.caption = _loc14_.localizationDescription;
         _SafeStr_2639.y = _productName.y + _productName.height;
         if(_catalog.multiplePurchaseEnabled && _loc14_.bundlePurchaseAllowed && _SafeStr_9990)
         {
            setSpinnerToBundleRuleset();
            setBundleInfoWidgetToOffer(_loc14_);
            _SafeStr_8847 = false;
         }
         else
         {
            events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_HIDE"));
            events.dispatchEvent(new CatalogWidgetBundleDisplayExtraInfoEvent("CWPPEIE_HIDE"));
            _SafeStr_8847 = true;
         }
         if(_SafeStr_8847)
         {
            _SafeStr_7157 = _catalog.utils.showPriceOnProduct(_loc14_,_window,_SafeStr_7157,_SafeStr_3030,-6,false,6,page.acceptSeasonCurrencyAsCredits,page.acceptSeasonCurrencyAsCredits);
         }
         else if(_SafeStr_7157 != null)
         {
            _window.removeChild(_SafeStr_7157);
            _SafeStr_7157.dispose();
            _SafeStr_7157 = null;
         }
         if(_loc14_.badgeCode != null && _loc14_.badgeCode != "")
         {
            _catalog.utils.showExtraOnProduct(4,_loc14_.badgeCode,_window,6,38,true,false);
         }
         else if(_loc14_.extraChatStyleCode && _loc14_.extraChatStyleCode != "")
         {
            _catalog.utils.showExtraOnProduct(9,_loc14_.extraChatStyleCode,_window,6,38,true,false);
         }
         else if(ninjaEffectBundled(param1))
         {
            _catalog.utils.showAssetImageAsBadgeOnProduct("catalogue_effects_ninja",_window,6,38,true,false);
         }
         else
         {
            _catalog.utils.hideExtraFromProduct(_window);
         }
         if(_SafeStr_7257 != null)
         {
            _SafeStr_7257.visible = false;
         }
         if(_SafeCls_6253.hasProductImage(_loc14_.localizationId))
         {
            setPreviewFromAsset(_SafeCls_6253.PRODUCT_IMAGES[_loc14_.localizationId]);
            if(_SafeStr_6771 != null)
            {
               _SafeStr_6771.visible = false;
            }
         }
         else
         {
            var _loc27_:Point = new Point(0,0);
            var _loc4_:RoomPreviewer = _catalog.roomPreviewer;
            switch(_loc14_.pricingModel)
            {
               case "pricing_model_bundle":
                  var _loc33_:BitmapData = _SafeStr_8961.clone();
                  if(_bundleGrid != null)
                  {
                     _bundleGrid.visible = true;
                     var _loc2_:BundleProductContainer = _loc14_.productContainer as BundleProductContainer;
                     null.populateItemGrid(_bundleGrid,_gridItemLayout);
                     _bundleGrid.scrollV = 0;
                  }
                  if(_SafeStr_6771 != null)
                  {
                     _SafeStr_6771.visible = false;
                  }
                  break;
               case "pricing_model_single":
               case "pricing_model_multi":
               case "pricing_model_furniture":
                  var _loc24_:_SafeCls_6006 = _loc14_.product;
                  if(_SafeStr_6771 != null && _SafeStr_9401)
                  {
                     if(null.productType == "s" || null.productType == "i" || null.productType == "e")
                     {
                        _SafeStr_6771.visible = true;
                     }
                     else
                     {
                        _SafeStr_6771.visible = false;
                     }
                  }
                  switch(null.productType)
                  {
                     case "s":
                        var _loc8_:_SafeCls_6123 = page.viewer.roomEngine.getFurnitureImage(null.productClassId,new Vector3d(90,0,0),64,this,0,null.extraParam,-1,-1,_overrideStuffData);
                        _loc14_.previewCallbackId = null.id;
                        break;
                     case "i":
                        if(null.furnitureData.category == 2 || null.furnitureData.category == 3 || null.furnitureData.category == 4)
                        {
                           var _loc29_:String = _catalog.roomEngine.getRoomStringValue(_catalog.roomEngine.activeRoomId,"room_wall_type");
                           var _loc22_:String = _catalog.roomEngine.getRoomStringValue(_catalog.roomEngine.activeRoomId,"room_floor_type");
                           var _loc10_:String = _catalog.roomEngine.getRoomStringValue(_catalog.roomEngine.activeRoomId,"room_landscape_type");
                           _loc29_ = "101";
                           _loc22_ = "101";
                           _loc10_ = "1.1";
                           null.updateRoomWallsAndFloorVisibility(true,true);
                           var _loc21_:String = null.furnitureData.category == 3 ? null.extraParam : null;
                           var _loc3_:String = null.furnitureData.category == 2 ? null.extraParam : null;
                           var _loc34_:String = null.furnitureData.category == 4 ? null.extraParam : null;
                           null.updateObjectRoom(null,null,null);
                           if(null.furnitureData.category == 4)
                           {
                              var _loc12_:_SafeCls_5982 = _catalog.getFurnitureDataByName("ads_twi_windw","i");
                              null.addWallItemIntoRoom(null.id,new Vector3d(90,0,0),null.customParams);
                           }
                           break;
                        }
                        _loc8_ = page.viewer.roomEngine.getWallItemImage(null.productClassId,new Vector3d(90,0,0),64,this,0,null.extraParam);
                        _loc14_.previewCallbackId = null.id;
                        break;
                     case "r":
                        var _loc32_:_SafeCls_5991 = _catalog.avatarRenderManager.createAvatarImage(null.extraParam,"h",null);
                        _loc32_.appendAction("gest","sml");
                        null.setDirection("full",4);
                        null.setDirection("head",3);
                        _loc33_ = null.getCroppedImage("full");
                        break;
                     case "e":
                        var _loc13_:_SafeCls_4295 = page.viewer.catalog.windowManager;
                        var _loc5_:_SafeCls_5986 = _window.findChildByName("pixelsBackground") as _SafeCls_5986;
                        var _loc18_:Number = 4291611852;
                        _loc33_ = new BitmapData(_SafeStr_3030.width,_SafeStr_3030.height,false,0);
                        var _loc16_:BitmapData = null;
                        var _loc9_:HabboCatalog = page.viewer.catalog as HabboCatalog;
                        if(_loc9_.avatarRenderManager != null)
                        {
                           var _loc28_:String = null.sessionDataManager.figure;
                           var _loc30_:_SafeCls_5991 = null.avatarRenderManager.createAvatarImage(null,"h");
                           if(_loc30_ != null)
                           {
                              null.setDirection("head",3);
                              null.initActionAppends();
                              null.appendAction("gest","sml");
                              null.appendAction("fx",null.productClassId);
                              null.endActionAppends();
                              null.updateAnimationByFrames(1);
                              null.updateAnimationByFrames(1);
                              _loc16_ = null.getImage("full",true);
                              var _loc6_:Point = new Point(0,0);
                              var _loc31_:int = 64;
                              var _loc11_:Point = new Point((null.width - 0) / 2,null.height - 0 / 4);
                              addEffectSprites(null,null,null,null.add(null),false);
                              null.copyPixels(null,null.rect,null,null,null,true);
                              addEffectSprites(null,null,null,null.add(null));
                           }
                        }
                        break;
                     default:
                        if(ProductDisplayWrapper.isSupported(null.productType) && _SafeStr_7257 != null)
                        {
                           _SafeStr_7257.visible = true;
                           _SafeStr_8873.productInfo = new ProductDisplayWrapper(null);
                           break;
                        }
                        _SafeCls_48.log("[Product View Catalog Widget] Unknown Product Type: " + null.productType);
                        break;
                     case "h":
                  }
                  break;
               default:
                  _SafeCls_48.log("[Product View Catalog Widget] Unknown pricing model" + _loc14_.pricingModel);
            }
            setPreviewImage(null,true,null);
         }
         (_productName as ITextWindow).textColor = 4278190080;
         (_SafeStr_2639 as ITextWindow).textColor = 4278190080;
         _window.invalidate();
      }
      
      private function setBundleInfoWidgetToOffer(param1:_SafeCls_5979) : void
      {
         var _loc2_:ExtraInfoItemData = new ExtraInfoItemData(5);
         _loc2_.activityPointType = param1.activityPointType;
         _loc2_.priceActivityPoints = param1.priceInActivityPoints;
         _loc2_.priceCredits = param1.priceInCredits;
         _loc2_.priceSilver = param1.priceInSilver;
         _loc2_.badgeCode = param1.badgeCode;
         events.dispatchEvent(new CatalogWidgetBundleDisplayExtraInfoEvent("CWPPEIE_RESET",_loc2_));
      }
      
      private function setSpinnerToBundleRuleset() : void
      {
         if(_catalog.bundleDiscountEnabled)
         {
            events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_RESET",1,_catalog.utils.bundleDiscountFlatPriceSteps));
         }
         else
         {
            events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_RESET",1));
         }
         events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_SHOW"));
         if(_catalog.bundleDiscountRuleset != null)
         {
            events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_SET_MAX",_catalog.bundleDiscountRuleset.maxPurchaseSize));
         }
         events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_SET_MIN",1));
      }
      
      private function addEffectSprites(param1:BitmapData, param2:_SafeCls_5991, param3:Point, param4:Point, param5:Boolean = true) : void
      {
         var _loc9_:* = null;
         var _loc17_:int = 0;
         var _loc10_:_SafeCls_6150 = null;
         var _loc19_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc20_:int = 0;
         var _loc18_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         for each(_loc9_ in param2.getSprites())
         {
            _loc17_ = int(_window.getChildIndex(_SafeStr_3030));
            _loc10_ = param2.getLayerData(_loc9_);
            _loc19_ = 0;
            _loc14_ = _loc9_.getDirectionOffsetX(param2.getDirection());
            _loc15_ = _loc9_.getDirectionOffsetY(param2.getDirection());
            _loc16_ = _loc9_.getDirectionOffsetZ(param2.getDirection());
            _loc20_ = 0;
            if(!param5)
            {
               if(_loc16_ >= 0)
               {
                  continue;
               }
            }
            else if(_loc16_ < 0)
            {
               continue;
            }
            if(_loc9_.hasDirections)
            {
               _loc20_ = param2.getDirection();
            }
            if(_loc10_ != null)
            {
               _loc19_ = _loc10_.animationFrame;
               _loc14_ += _loc10_.dx;
               _loc15_ += _loc10_.dy;
               _loc20_ += _loc10_.directionOffset;
            }
            if(_loc20_ < 0)
            {
               _loc20_ += 8;
            }
            if(_loc20_ > 7)
            {
               _loc20_ -= 8;
            }
            var _loc7_:String = param2.getScale() + "_" + _loc9_.member + "_" + _loc20_ + "_" + _loc19_;
            var _loc6_:BitmapDataAsset = param2.getAsset(null);
            if(_loc6_ != null)
            {
               var _loc8_:BitmapData = (null.content as BitmapData).clone();
               _loc18_ = 1;
               _loc12_ = param4.x - 1 * null.offset.x + _loc14_;
               _loc13_ = param4.y - 1 * null.offset.y + _loc15_;
               if(_loc9_.ink == 33)
               {
                  var _loc11_:Matrix = new Matrix(1,0,0,1,_loc12_ - param3.x,_loc13_ - param3.y);
                  param1.draw(null,null,null,"add",null,false);
               }
               else
               {
                  param1.copyPixels(null,null.rect,new Point(_loc12_ - param3.x,_loc13_ - param3.y));
               }
            }
         }
      }
      
      private function removeEffectSprites() : void
      {
         for each(var _loc1_ in _SafeStr_9551)
         {
            _window.removeChild(_loc1_);
            _loc1_.dispose();
            _loc1_ = null;
         }
         _SafeStr_9551 = [];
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
               setPreviewImage(param2,true);
               _loc3_.previewCallbackId = 0;
               break;
            }
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function setPreviewImage(param1:BitmapData, param2:Boolean, param3:Point = null) : void
      {
         var _loc4_:Point = null;
         if(_SafeStr_3030 != null && !window.disposed)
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
            _loc4_ = new Point((_SafeStr_3030.width - param1.width) / 2,(_SafeStr_3030.height - param1.height) / 2);
            _SafeStr_3030.bitmap.copyPixels(param1,param1.rect,_loc4_,null,null,true);
            _SafeStr_3030.invalidate();
            _SafeStr_3030.x = _previewOffset.x;
            _SafeStr_3030.y = _previewOffset.y;
            if(param3 != null)
            {
               _SafeStr_3030.x += param3.x;
               _SafeStr_3030.y += param3.y;
            }
         }
         if(param2)
         {
            param1.dispose();
         }
      }
      
      private function setPreviewFromAsset(param1:String) : void
      {
         if(!param1 || !page || !page.viewer || !page.viewer.catalog || !page.viewer.catalog.assets)
         {
            return;
         }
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
         if(!param1 || !page || !page.viewer || !page.viewer.catalog)
         {
            return;
         }
         var _loc4_:String = page.viewer.catalog.imageGalleryHost + param1 + ".gif";
         _SafeCls_48.log("[Product View Catalog Widget] Retrieve Product Preview Asset: " + _loc4_);
         var _loc2_:URLRequest = new URLRequest(_loc4_);
         if(!page.viewer.catalog.assets)
         {
            return;
         }
         var _loc3_:AssetLoaderStruct = page.viewer.catalog.assets.loadAssetFromFile(param1,_loc2_,"image/gif");
         if(!_loc3_)
         {
            return;
         }
         _loc3_.addEventListener("AssetLoaderEventComplete",onPreviewImageReady);
      }
      
      private function onPreviewImageReady(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ != null)
         {
            setPreviewFromAsset(_loc2_.assetName);
            _loc2_.removeEventListener("AssetLoaderEventComplete",onPreviewImageReady);
         }
      }
      
      private function onStuffDataSet(param1:SetRoomPreviewerStuffDataEvent) : void
      {
         _overrideStuffData = param1.stuffData;
         if(_SafeStr_8520 != null)
         {
            var _loc2_:RoomPreviewer = (page.viewer.catalog as HabboCatalog).roomPreviewer;
            onPreviewProduct(_SafeStr_8520);
         }
      }
      
      private function onSpinnerEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         if(param1.type == "CWSE_VALUE_CHANGED")
         {
            _loc2_ = window.findChildByName("price_box_new") as _SafeCls_5986;
            if(_loc2_ != null && _SafeStr_8520 != null)
            {
               _catalog.utils.showPriceInContainer(_loc2_,_SafeStr_8520.offer);
            }
         }
      }
      
      private function onTotalPriceWidgetInitialized(param1:Event) : void
      {
         _SafeStr_9990 = true;
      }
      
      override public function closed() : void
      {
         var _loc1_:RoomPreviewer = (page.viewer.catalog as HabboCatalog).roomPreviewer;
         if(_loc1_)
         {
            _loc1_.disableUpdate = true;
         }
      }
      
      public function onDragAndDropDone(param1:Boolean, param2:String) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6025 = "_-32z"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6078 = "_-wH"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6150 = "_-Cs"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeCls_6253 = "_-Z1C"
 * @identifier _SafeStr_2639 = "_-RX"
 * @identifier _SafeStr_3030 = "_-a18"
 * @identifier _SafeStr_6771 = "_-82F"
 * @identifier _SafeStr_7025 = "_-FU"
 * @identifier _SafeStr_7157 = "_-db"
 * @identifier _SafeStr_7257 = "_-M2R"
 * @identifier _SafeStr_8021 = "_-A2b"
 * @identifier _SafeStr_8520 = "_-g1l"
 * @identifier _SafeStr_8847 = "_-N27"
 * @identifier _SafeStr_8873 = "_-61h"
 * @identifier _SafeStr_8961 = "_-82p"
 * @identifier _SafeStr_9401 = "_-A1N"
 * @identifier _SafeStr_9551 = "_-rI"
 * @identifier _SafeStr_9990 = "_-4L"
 * @identifier _SafeStr_10425 = "_-HA"
 */
