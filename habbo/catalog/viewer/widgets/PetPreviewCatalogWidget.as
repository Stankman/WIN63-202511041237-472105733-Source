package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.avatar.pets.PetCustomPart;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.PetColorResult;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class PetPreviewCatalogWidget extends CatalogWidget implements _SafeCls_6184, _SafeCls_5993
   {
      
      private var PET_TYPE_ID:int = 15;
      
      private var BREED:int = 1;
      
      private var COLOR:int = 16777215;
      
      private var PALETTE_ID:int = 2;
      
      private var PART_ID:int = -1;
      
      private var _productName:_SafeCls_5959;
      
      private var _SafeStr_2639:_SafeCls_5959;
      
      private var _SafeStr_3030:_SafeCls_6139;
      
      private var _previewOffset:Point;
      
      private var _SafeStr_8735:int;
      
      protected var _gridItemLayout:XML;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7157:_SafeCls_5959;
      
      public function PetPreviewCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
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
         _productName = _window.findChildByName("ctlg_product_name");
         _productName.caption = "";
         _SafeStr_2639 = _window.findChildByName("ctlg_description");
         _SafeStr_2639.caption = "";
         _SafeStr_3030 = _window.findChildByName("ctlg_teaserimg_1") as _SafeCls_6139;
         _previewOffset = new Point(_SafeStr_3030.x,_SafeStr_3030.y);
         var _loc1_:XmlAsset = page.viewer.catalog.assets.getAssetByName("gridItem") as XmlAsset;
         _gridItemLayout = _loc1_.content as XML;
         var _loc2_:_SafeCls_6123 = (page.viewer.catalog as HabboCatalog).roomEngine.getPetImage(PET_TYPE_ID,PALETTE_ID,COLOR,new Vector3d(90),64,this,true,0);
         if(_loc2_ != null)
         {
            setPreviewImage(_loc2_.data,true,new Point(0,0));
            _SafeStr_8735 = _loc2_.id;
         }
         events.addEventListener("SELECT_PRODUCT",onPreviewProduct);
         return true;
      }
      
      private function onPreviewProduct(param1:SelectProductEvent) : void
      {
         var _loc30_:String = null;
         var _loc24_:String = null;
         if(param1 == null)
         {
            return;
         }
         var _loc7_:_SafeCls_5979 = param1.offer;
         var _loc25_:_SafeCls_6043 = page.viewer.catalog.getProductData(_loc7_.localizationId);
         if(_loc25_ != null)
         {
            _loc30_ = "${" + _loc25_.name + "}";
            _loc24_ = "${" + _loc25_.description + "}";
         }
         else
         {
            _loc30_ = "${" + _loc7_.localizationId + "}";
            _loc24_ = "${" + _loc7_.localizationId + "}";
         }
         _productName.caption = _loc30_;
         _SafeStr_2639.caption = _loc24_;
         _SafeStr_2639.y = _productName.y + _productName.height + 5;
         _SafeStr_7157 = _catalog.utils.showPriceOnProduct(param1.offer,_window,_SafeStr_7157,_SafeStr_3030,-6,true,6);
         var _loc20_:Point = new Point(0,0);
         var _loc28_:IRoomEngine = (page.viewer.catalog as HabboCatalog).roomEngine;
         switch(_loc7_.pricingModel)
         {
            case "pricing_model_single":
            case "pricing_model_multi":
               var _loc18_:_SafeCls_6006 = _loc7_.product;
               var _loc11_:_SafeCls_5982 = _loc18_.furnitureData;
               if(_loc11_ == null || null.customParams == null)
               {
                  _SafeCls_48.log("[Pet Preview Catalog Widget] Unsupported product: " + null.productType);
                  break;
               }
               var _loc21_:String = null.customParams;
               var _loc2_:Array = _loc21_.split(" ");
               if(null.length < 1)
               {
                  _SafeCls_48.log("[Pet Preview Catalog Widget] Invalid custom params: " + null.productType);
                  break;
               }
               var _loc29_:int = int(null[0]);
               var _loc15_:Array = [];
               switch(int(null.category) - 13)
               {
                  case 0:
                     if(null.length < 2)
                     {
                        _SafeCls_48.log("[Pet Preview Catalog Widget] Invalid custom params: " + null.productType);
                        break;
                     }
                     var _loc13_:String = null[1];
                     var _loc6_:Array = _loc28_.getPetColorsByTag(0,null);
                     for each(var _loc3_ in null)
                     {
                        if(_loc3_.breed == BREED)
                        {
                           var _loc19_:int = int(_loc3_.id);
                           break;
                        }
                     }
                     switch(0 - 15)
                     {
                        case 0:
                           var _loc5_:int = 2;
                           var _loc17_:int = 3;
                           var _loc10_:PetColorResult = _loc28_.getPetDefaultPalette(0,"hair");
                           var _loc9_:PetColorResult = _loc28_.getPetDefaultPalette(0,"tail");
                           var _loc16_:int = -1;
                           var _loc27_:int = -1;
                           var _loc8_:PetCustomPart = new PetCustomPart(0,-1,0);
                           var _loc22_:PetCustomPart = new PetCustomPart(0,-1,0);
                           _loc15_ = [null,null];
                     }
                     var _loc4_:_SafeCls_6123 = _loc28_.getPetImage(0,0,COLOR,new Vector3d(90),64,this,true,0,null);
                     break;
                  case 1:
                     if(null.length < 4)
                     {
                        _SafeCls_48.log("[Pet Preview Catalog Widget] Invalid custom params: " + null.productType);
                        break;
                     }
                     var _loc14_:Array = (null[1] as String).split(",");
                     var _loc26_:Array = (null[2] as String).split(",");
                     var _loc12_:Array = (null[3] as String).split(",");
                     var _loc23_:int = 0;
                     while(0 < null.length)
                     {
                        null.push(new PetCustomPart(int(null[0]),int(null[0]),int(null[0])));
                        _loc23_++;
                     }
                     _loc4_ = _loc28_.getPetImage(0,PALETTE_ID,COLOR,new Vector3d(90),64,this,true,0,null);
                     break;
                  case 2:
                     if(null.length < 3)
                     {
                        _SafeCls_48.log("[Pet Preview Catalog Widget] Invalid custom params: " + null.productType);
                        break;
                     }
                     _loc14_ = (null[1] as String).split(",");
                     _loc12_ = (null[2] as String).split(",");
                     _loc23_ = 0;
                     while(0 < null.length)
                     {
                        null.push(new PetCustomPart(int(null[0]),PART_ID,int(null[0])));
                        _loc23_++;
                     }
                     _loc4_ = _loc28_.getPetImage(0,PALETTE_ID,COLOR,new Vector3d(90),64,this,true,0,null);
                     break;
                  case 3:
                     if(null.length < 4)
                     {
                        _SafeCls_48.log("[Pet Preview Catalog Widget] Invalid custom params: " + null.productType);
                     }
                     null.push(new PetCustomPart(int(null[1]),int(null[2]),int(null[3])));
                     _loc4_ = _loc28_.getPetImage(0,PALETTE_ID,COLOR,new Vector3d(90),64,this,true,0,null);
                     break;
                  default:
                     _SafeCls_48.log("[Pet Preview Catalog Widget] Unsupported Product Type: " + null.productType);
               }
               break;
            default:
               _SafeCls_48.log("[Pet Preview Catalog Widget] Unknown pricing model" + _loc7_.pricingModel);
         }
         setPreviewImage(null,true,_loc20_);
         _window.invalidate();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed || page == null || page.offers == null)
         {
            return;
         }
         if(_SafeStr_8735 == param1)
         {
            setPreviewImage(param2,true);
            _SafeStr_8735 = 0;
         }
         else
         {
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_2639 = "_-RX"
 * @identifier _SafeStr_3030 = "_-a18"
 * @identifier _SafeStr_7157 = "_-db"
 * @identifier _SafeStr_8735 = "_-Q1m"
 */
