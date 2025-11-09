package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_1351._SafeCls_2008;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetApproveNameResultEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColourIndexEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColoursEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetPurchaseOverrideEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSellablePetPalettesEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class PetsCatalogWidget extends CatalogWidget implements _SafeCls_6184, _SafeCls_5993
   {
      
      private var _offers:_SafeCls_58;
      
      private var _SafeStr_6883:int = -1;
      
      private var _SafeStr_6974:int = 0;
      
      private var _SafeStr_7304:int = 0;
      
      private var _SafeStr_9539:String;
      
      private var _SafeStr_7489:Boolean = false;
      
      private var _SafeStr_6748:Array;
      
      private var _availableColors:Array;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7157:_SafeCls_5959;
      
      private var _SafeStr_9771:int = -1;
      
      private var _SafeStr_6555:_SafeCls_5959;
      
      public function PetsCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         _SafeStr_7489 = false;
         _offers.dispose();
         _offers = null;
         _SafeStr_6748 = null;
         _availableColors = null;
         _catalog = null;
         _SafeStr_7157 = null;
         super.dispose();
         _SafeStr_2472 = true;
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_7489 = false;
         var _loc2_:_SafeCls_5959 = window.findChildByName("ctlg_buy_button");
         _SafeStr_6555 = window.findChildByName("name_input_text");
         if(_SafeStr_6555 == null)
         {
            return false;
         }
         _SafeStr_6555.caption = "";
         _offers = new _SafeCls_58();
         if(page.offers.length == 0)
         {
            return false;
         }
         var _loc1_:_SafeCls_5979 = page.offers[0];
         _SafeStr_6883 = getPetTypeIndexFromProduct(_loc1_.localizationId);
         if(_SafeStr_6883 >= 8)
         {
            return false;
         }
         updateAvailablePalettes(_loc1_.localizationId);
         _SafeStr_9539 = _loc1_.localizationId;
         updateAvailableColors();
         _offers.add(_SafeStr_6883,_loc1_);
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         events.addEventListener("COLOUR_INDEX",onColourIndex);
         events.addEventListener("CWE_APPROVE_RESULT",onApproveNameResult);
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         events.addEventListener("SELLABLE_PET_PALETTES",onSellablePetPalettes);
         return true;
      }
      
      private function updateAvailableColors() : void
      {
         _availableColors = [];
         if(_SafeStr_6883 == 0)
         {
            _availableColors = [16743226,16750435,16764339,16094464,16498012,16704690,15586304,16115545,16513201,8694111,11585939,14413767,6664599,9553845,12971486,8358322,10002885,13292268,10780600,12623573,14403561,12418717,14327229,15517403,14515069,15764368,16366271,11250603,13948116,16777215,14256481,14656129,15848130,14005087,14337152,15918540,15118118,15531929,9764857,11258085];
         }
         else if(_SafeStr_6883 == 1)
         {
            _availableColors = [16743226,16750435,16764339,16094464,16498012,16704690,15586304,16115545,16513201,8694111,11585939,14413767,6664599,9553845,12971486,8358322,10002885,13292268,10780600,12623573,14403561,12418717,14327229,15517403,14515069,15764368,16366271,11250603,13948116,16777215,14256481,14656129,15848130,14005087,14337152,15918540,15118118,15531929,9764857,11258085];
         }
         else if(_SafeStr_6883 == 2)
         {
            _availableColors = [16579283,15378351,8830016,15257125,9340985,8949607,6198292,8703620,9889626,8972045,12161285,13162269,8620113,12616503,8628101,13827840,9764857];
         }
         else if(_SafeStr_6883 == 3)
         {
            _availableColors = [16777215,15658734,14540253];
         }
         else if(_SafeStr_6883 == 4)
         {
            _availableColors = [16777215,16053490,15464440,16248792,15396319,15007487];
         }
         else if(_SafeStr_6883 == 5)
         {
            _availableColors = [16777215,15658734,14540253];
         }
         else if(_SafeStr_6883 == 6)
         {
            _availableColors = [16777215,15658734,14540253,16767177,16770205,16751331];
         }
         else if(_SafeStr_6883 == 7)
         {
            _availableColors = [13421772,11447982,16751331,10149119,16763290,16743786];
         }
      }
      
      private function onWidgetsInitialized(param1:CatalogWidgetEvent = null) : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         events.dispatchEvent(new CatalogWidgetPurchaseOverrideEvent(onPurchase));
         var _loc2_:Offer = _offers.getWithIndex(0);
         if(_loc2_ != null)
         {
            events.dispatchEvent(new SelectProductEvent(_loc2_));
         }
         var _loc4_:Array = [];
         for each(var _loc3_ in _availableColors)
         {
            _loc4_.push(_loc3_);
         }
         events.dispatchEvent(new CatalogWidgetColoursEvent(_loc4_,"ctlg_clr_27x22_1","ctlg_clr_27x22_2","ctlg_clr_27x22_3"));
      }
      
      private function onPurchase(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_7489)
         {
            _SafeCls_48.log("* Cannot buy a pet, pending previous name approval.");
         }
         if(getPurchaseParameters() == "")
         {
            return;
         }
         _SafeStr_7489 = true;
         _catalog.approveName(_SafeStr_6555.caption,1);
      }
      
      public function onDropMenuEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_SELECTED")
         {
            var _loc3_:int = int(_SafeCls_6144(param2).selection);
            if(_SafeStr_6748 == null || 0 >= _SafeStr_6748.length)
            {
               return;
            }
            _SafeStr_6974 = 0;
            updateImage();
         }
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         updateImage();
      }
      
      private function onColourIndex(param1:CatalogWidgetColourIndexEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_7304 = param1.index;
         if(_SafeStr_7304 < 0 || _SafeStr_7304 > _availableColors.length)
         {
            _SafeStr_7304 = 0;
         }
         updateImage();
      }
      
      private function onApproveNameResult(param1:CatalogWidgetApproveNameResultEvent) : void
      {
         var nameValidationInfo:String;
         var extraParameter:String;
         var event:CatalogWidgetApproveNameResultEvent = param1;
         if(event == null || !_SafeStr_7489)
         {
            return;
         }
         _SafeStr_7489 = false;
         nameValidationInfo = event.nameValidationInfo;
         if(event.result != 0)
         {
            _catalog.purchaseWillBeGift(false);
         }
         switch(event.result - 1)
         {
            case 0:
               _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}",constructErrorMessage("long",nameValidationInfo),0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               return;
            case 1:
               _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}",constructErrorMessage("short",nameValidationInfo),0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               return;
            case 2:
               _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}",constructErrorMessage("chars",nameValidationInfo),0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               return;
            case 3:
               _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}",constructErrorMessage("bobba",nameValidationInfo),0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               return;
            default:
               extraParameter = getPurchaseParameters();
               if(extraParameter == "")
               {
                  _SafeCls_48.log("* Not enough information to buy a pet!");
                  return;
               }
               _SafeCls_48.log("* Will buy pet as " + extraParameter);
               _catalog.showPurchaseConfirmation(_offers.getWithIndex(0),page.pageId,extraParameter,1,null,null,true,getPetImage());
               return;
         }
      }
      
      private function constructErrorMessage(param1:String, param2:String) : String
      {
         var _loc4_:_SafeCls_52 = _catalog.localization;
         var _loc3_:String = "catalog.alert.petname." + param1;
         var _loc6_:String = _loc3_ + ".additionalInfo";
         _loc4_.registerParameter(_loc6_,"additional_info",param2);
         var _loc7_:* = _loc4_.getLocalization(_loc3_);
         var _loc5_:String = _loc4_.getLocalization(_loc6_);
         if(param2 != null && param2.length > 0 && _loc5_ != null && _loc5_.length > 0)
         {
            _loc7_ = _loc5_;
         }
         return _loc7_;
      }
      
      private function onSellablePetPalettes(param1:CatalogWidgetSellablePetPalettesEvent) : void
      {
         if(param1.productCode == _SafeStr_9539)
         {
            _SafeStr_6748 = parseSellablePalettes(param1.sellablePalettes);
            _SafeStr_6974 = 0;
            updatePaletteSelections();
         }
      }
      
      private function parseSellablePalettes(param1:Array) : Array
      {
         if(!param1)
         {
            return null;
         }
         var _loc2_:Array = [];
         for each(var _loc3_ in param1)
         {
            if(_loc3_.type == _SafeStr_6883 && _loc3_.sellable)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      private function updatePaletteSelections() : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_2008 = null;
         var _loc1_:_SafeCls_52 = _catalog.localization;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_6748.length)
         {
            _loc3_ = _SafeStr_6748[_loc4_] as _SafeCls_2008;
            _loc2_.push(_loc1_.getLocalization(getRaceLocalizationKey(_SafeStr_6883,_loc3_.breedId),getRaceLocalizationKey(_SafeStr_6883,_loc3_.breedId)));
            _loc4_++;
         }
         var _loc5_:_SafeCls_6144 = window.findChildByName("type_drop_menu") as _SafeCls_6144;
         if(_loc5_ == null)
         {
            return;
         }
         if(_loc2_.length > 1)
         {
            _loc5_.populate(_loc2_);
            _loc5_.selection = 0;
            _loc5_.procedure = onDropMenuEvent;
            _loc5_.visible = true;
         }
         else
         {
            _loc5_.visible = false;
         }
         updateImage();
      }
      
      private function getPetImage() : BitmapData
      {
         var _loc1_:Offer = _offers.getWithIndex(0);
         if(_loc1_ == null)
         {
            return null;
         }
         if(_SafeStr_6748 == null || _SafeStr_6974 >= _SafeStr_6748.length)
         {
            return null;
         }
         var _loc2_:* = 16777215;
         if(_SafeStr_7304 >= 0 && _SafeStr_7304 < _availableColors.length)
         {
            _loc2_ = uint(_availableColors[_SafeStr_7304]);
         }
         var _loc4_:int = _SafeStr_6883;
         var _loc3_:_SafeCls_2008 = _SafeStr_6748[_SafeStr_6974] as _SafeCls_2008;
         var _loc5_:int = _loc3_.paletteId;
         var _loc6_:_SafeCls_6123 = _catalog.roomEngine.getPetImage(_loc4_,_loc5_,_loc2_,new Vector3d(90,0,0),64,this);
         if(_loc6_ != null)
         {
            _SafeStr_9771 = _loc6_.id;
            return _loc6_.data;
         }
         return null;
      }
      
      private function updateImage() : void
      {
         var _loc1_:Offer = _offers.getWithIndex(0);
         if(_loc1_ == null || _SafeStr_6974 < 0)
         {
            return;
         }
         var _loc2_:BitmapData = getPetImage();
         if(_loc2_ != null)
         {
            setPreviewImage(_loc2_,true);
         }
         var _loc3_:_SafeCls_5959 = window.findChildByName("ctlg_teaserimg_1");
         _SafeStr_7157 = _catalog.utils.showPriceOnProduct(_loc1_,_window,_SafeStr_7157,_loc3_,-6,false,6);
      }
      
      private function getPurchaseParameters() : String
      {
         var color:uint;
         var data:_SafeCls_2008;
         var paletteId:int;
         var p:String;
         var name:String = _SafeStr_6555.caption;
         if(name == null || name.length == 0)
         {
            _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}","${catalog.alert.petname.empty}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
            {
               param1.dispose();
            });
            return "";
         }
         if(_SafeStr_6748 == null || _SafeStr_6974 >= _SafeStr_6748.length)
         {
            return "";
         }
         if(_SafeStr_7304 >= _availableColors.length)
         {
            return "";
         }
         color = uint(_availableColors[_SafeStr_7304]);
         data = _SafeStr_6748[_SafeStr_6974] as _SafeCls_2008;
         paletteId = data.paletteId;
         p = name + String.fromCharCode(10) + paletteId + String.fromCharCode(10) + addZeroPadding(color.toString(16).toUpperCase(),6);
         return p;
      }
      
      private function setPreviewImage(param1:BitmapData, param2:Boolean) : void
      {
         var _loc6_:_SafeCls_6139 = null;
         var _loc5_:int = 0;
         var _loc3_:BitmapData = null;
         var _loc4_:Point = null;
         if(!window.disposed)
         {
            if(param1 == null)
            {
               param1 = new BitmapData(1,1);
               param2 = true;
            }
            _loc6_ = window.findChildByName("ctlg_teaserimg_1") as _SafeCls_6139;
            if(_loc6_ != null)
            {
               if(_loc6_.bitmap == null)
               {
                  _loc6_.bitmap = new BitmapData(_loc6_.width,_loc6_.height,true,16777215);
               }
               _loc6_.bitmap.fillRect(_loc6_.bitmap.rect,16777215);
               _loc5_ = 2;
               _loc3_ = new BitmapData(param1.width * _loc5_,param1.height * _loc5_,true,16777215);
               _loc3_.draw(param1,new Matrix(_loc5_,0,0,_loc5_));
               _loc4_ = new Point((_loc6_.width - _loc3_.width) / 2,(_loc6_.height - _loc3_.height) / 2);
               _loc6_.bitmap.copyPixels(_loc3_,_loc3_.rect,_loc4_,null,null,true);
               _loc6_.invalidate();
               _loc3_.dispose();
            }
         }
         if(param2)
         {
            param1.dispose();
         }
      }
      
      private function getPetTypeIndexFromProduct(param1:String) : int
      {
         if(param1.length == 0)
         {
            return 0;
         }
         var _loc2_:int = 0;
         _loc2_ = param1.length - 1;
         while(_loc2_ >= 0)
         {
            if(isNaN(parseInt(param1.charAt(_loc2_))))
            {
               break;
            }
            _loc2_--;
         }
         if(_loc2_ > 0)
         {
            return int(param1.substring(_loc2_ + 1));
         }
         return -1;
      }
      
      private function getRaceLocalizationKey(param1:int, param2:int) : String
      {
         return "pet.breed." + param1 + "." + param2;
      }
      
      private function addZeroPadding(param1:String, param2:int) : String
      {
         while(param1.length < param2)
         {
            param1 = "0" + param1;
         }
         return param1;
      }
      
      private function updateAvailablePalettes(param1:String) : void
      {
         if(_SafeStr_6748 == null)
         {
            var _loc2_:Array = _catalog.getSellablePetPalettes(param1);
            _SafeStr_6748 = parseSellablePalettes(null);
            _SafeStr_6974 = 0;
            if(_SafeStr_6748 != null)
            {
               updatePaletteSelections();
            }
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         if(param1 == _SafeStr_9771)
         {
            setPreviewImage(param2,true);
            onWidgetsInitialized();
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2008 = "_-rT"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafePkg_1351 = "_-VT"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6555 = "_-n15"
 * @identifier _SafeStr_6748 = "_-rV"
 * @identifier _SafeStr_6883 = "_-12z"
 * @identifier _SafeStr_6974 = "_-uw"
 * @identifier _SafeStr_7157 = "_-db"
 * @identifier _SafeStr_7304 = "_-wd"
 * @identifier _SafeStr_7489 = "_-ZL"
 * @identifier _SafeStr_9539 = "_-Nv"
 * @identifier _SafeStr_9771 = "_-32V"
 */
