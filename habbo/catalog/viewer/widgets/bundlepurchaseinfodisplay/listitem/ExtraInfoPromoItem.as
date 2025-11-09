package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.HabboCatalogUtils;
   import com.sulake.habbo.catalog.viewer.widgets.BundlePurchaseExtraInfoWidget;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.UpdateableExtraInfoListItem;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBundleDisplayExtraInfoEvent;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class ExtraInfoPromoItem extends UpdateableExtraInfoListItem
   {
      
      private static const _SafeStr_10785:String = "catalog.bundlewidget.discount.promo";
      
      private var _window:_SafeCls_5986 = null;
      
      private var _SafeStr_8908:Boolean = true;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_8315:_SafeCls_58;
      
      private var _SafeStr_8476:int = 0;
      
      private var _SafeStr_6541:BundlePurchaseExtraInfoWidget;
      
      private var _SafeStr_7508:Number = 0;
      
      private var _SafeStr_7791:Timer;
      
      public function ExtraInfoPromoItem(param1:BundlePurchaseExtraInfoWidget, param2:int, param3:ExtraInfoItemData, param4:HabboCatalog)
      {
         super(null,param2,param3,0);
         _SafeStr_6541 = param1;
         _catalog = param4;
         createNextDiscountMap();
         resolveNextDiscountLevel();
         _SafeStr_7791 = new Timer(50);
         _SafeStr_7791.addEventListener("timer",onEffectTimer);
         _SafeStr_7791.start();
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_7791.stop();
            _SafeStr_7791.removeEventListener("timer",onEffectTimer);
            _SafeStr_7791 = null;
            _SafeStr_8315 = null;
            _catalog = null;
            super.dispose();
         }
      }
      
      override public function update(param1:ExtraInfoItemData) : void
      {
         super.update(param1);
         var _loc2_:int = _SafeStr_8476;
         resolveNextDiscountLevel();
         if(_SafeStr_8476 != _loc2_)
         {
            _SafeStr_7508 = 1;
         }
         _SafeStr_8908 = true;
         render();
      }
      
      override public function getRenderedWindow() : _SafeCls_5986
      {
         if(_window == null)
         {
            createWindow();
         }
         if(_SafeStr_8908)
         {
            render();
         }
         return _window;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_5986(_catalog.utils.createWindow("discountPromoItem"));
         _window.procedure = windowProcedure;
         var _loc1_:_SafeCls_6139 = _SafeCls_6139(_window.findChildByName("icon_bitmap"));
         HabboCatalogUtils.replaceCenteredImage(_loc1_,BitmapData(_catalog.assets.getAssetByName("thumb_up").content).clone());
      }
      
      private function render() : void
      {
         _catalog.localization.registerParameter("catalog.bundlewidget.discount.promo","quantity",_SafeStr_8476.toString());
         _catalog.localization.registerParameter("catalog.bundlewidget.discount.promo","discount",_SafeStr_8315.getValue(_SafeStr_8476));
         var _loc1_:String = _catalog.localization.getLocalizationRaw("catalog.bundlewidget.discount.promo").value;
         _window.findChildByName("promo_text").caption = _loc1_;
         _window.findChildByName("promo_text_effect").caption = _loc1_;
         _SafeStr_8908 = false;
      }
      
      private function resolveNextDiscountLevel() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = _SafeStr_8315.getKeys();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(int(_loc1_[_loc2_]) > data.quantity)
            {
               _SafeStr_8476 = int(_loc1_[_loc2_]);
               break;
            }
            _loc2_++;
         }
      }
      
      private function createNextDiscountMap() : void
      {
         _SafeStr_8315 = new _SafeCls_58();
         var _loc2_:int = 1;
         var _loc3_:int = 0;
         while(true)
         {
            var _loc4_:int = _catalog.utils.calculateBundlePrice(true,1,0);
            var _loc1_:int = 0 - 0;
            _loc2_++;
         }
      }
      
      private function onEffectTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_7508 > 0)
         {
            _SafeStr_7508 -= 0.1;
            if(_SafeStr_7508 < 0)
            {
               _SafeStr_7508 = 0;
            }
            _window.findChildByName("promo_text_effect").blend = _SafeStr_7508;
         }
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2.name == "click_region")
         {
            switch(param1.type)
            {
               case "WME_CLICK":
                  _SafeStr_6541.events.dispatchEvent(new CatalogWidgetBundleDisplayExtraInfoEvent("CWPPEIE_ITEM_CLICKED",data,id));
                  break;
               case "WME_OVER":
                  ITextWindow(_window.findChildByName("promo_text")).textColor = 12582911;
                  break;
               case "WME_OUT":
                  ITextWindow(_window.findChildByName("promo_text")).textColor = 16777215;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7508 = "_-P1X"
 * @identifier _SafeStr_7791 = "_-I7"
 * @identifier _SafeStr_8315 = "_-TJ"
 * @identifier _SafeStr_8476 = "_-KT"
 * @identifier _SafeStr_8908 = "_-L1S"
 * @identifier _SafeStr_10785 = "_-O1l"
 */
