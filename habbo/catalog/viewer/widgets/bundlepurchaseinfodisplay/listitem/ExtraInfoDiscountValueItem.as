package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.HabboCatalogUtils;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.UpdateableExtraInfoListItem;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class ExtraInfoDiscountValueItem extends UpdateableExtraInfoListItem
   {
      
      private static const ELEMENT_SPLASH_STAR:String = "icon_splash_bitmap";
      
      private static const _SafeStr_10419:String = "icon_bitmap";
      
      private static const _SafeStr_10600:String = "total_currency_value_left";
      
      private static const _SafeStr_10550:String = "total_currency_icon_left";
      
      private static const ELEMENT_TOTAL_LEFT_CURRENCY_STRIKETHROUGH:String = "striketrough_total_currency_left";
      
      private static const _SafeStr_10486:String = "total_currency_value_right";
      
      private static const _SafeStr_10883:String = "total_currency_icon_right";
      
      private static const ELEMENT_TOTAL_RIGHT_CURRENCY_STRIKETHROUGH:String = "striketrough_total_currency_right";
      
      private static const _SafeStr_10557:String = "discount_currency_value_left";
      
      private static const _SafeStr_10271:String = "discount_currency_icon_left";
      
      private static const _SafeStr_10361:String = "discount_currency_value_right";
      
      private static const _SafeStr_10377:String = "discount_currency_icon_right";
      
      private static const STRIKETHROUGH_LEFT_MARGIN:int = 4;
      
      private static const STRIKETHROUGH_RIGHT_MARGIN:int = 20;
      
      private var _window:_SafeCls_5986 = null;
      
      private var _SafeStr_8908:Boolean = true;
      
      private var _catalog:HabboCatalog;
      
      private var _starAnimationOffset:int = 0;
      
      private var _SafeStr_7992:Timer;
      
      private var _SafeStr_8676:Boolean;
      
      private var _SafeStr_8125:Boolean;
      
      private var _SafeStr_8915:Boolean;
      
      private var _SafeStr_9709:Boolean = false;
      
      public function ExtraInfoDiscountValueItem(param1:int, param2:ExtraInfoItemData, param3:HabboCatalog)
      {
         super(null,param1,param2,1,true);
         _catalog = param3;
         _SafeStr_7992 = new Timer(150);
         _SafeStr_7992.addEventListener("timer",starAnimationTimerEvent);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_7992 != null)
            {
               _SafeStr_7992.stop();
               _SafeStr_7992 = null;
            }
            _catalog = null;
            super.dispose();
         }
      }
      
      override public function update(param1:ExtraInfoItemData) : void
      {
         super.update(param1);
         _SafeStr_8676 = false;
         _SafeStr_8125 = false;
         _SafeStr_8915 = false;
         if(param1.priceCredits > 0 && param1.priceActivityPoints > 0)
         {
            _SafeStr_8676 = true;
         }
         else if(param1.priceActivityPoints > 0 && param1.priceCredits == 0)
         {
            _SafeStr_8915 = true;
         }
         else
         {
            _SafeStr_8125 = true;
         }
         _SafeStr_8908 = true;
         render();
         if(!_SafeStr_9709)
         {
            setCurrencyIcons();
         }
      }
      
      override public function getRenderedWindow() : _SafeCls_5986
      {
         if(_SafeStr_8908)
         {
            render();
         }
         return _window;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_5986(_catalog.utils.createWindow("discountValueItem"));
         setElementBitmap("icon_bitmap","thumb_up");
         startSplashAnimation();
      }
      
      private function render() : void
      {
         if(_window == null)
         {
            createWindow();
         }
         updateColumns();
         updatePriceIndicators();
         updateStrikeThroughElements();
         _SafeStr_8908 = false;
      }
      
      private function updateColumns() : void
      {
         if(_SafeStr_8915 || _SafeStr_8125)
         {
            setLeftColumnVisibility(false);
         }
         else
         {
            setLeftColumnVisibility(true);
         }
      }
      
      private function setCurrencyIcons() : void
      {
         if(_SafeStr_8676)
         {
            setIconStyle("total_currency_icon_left",-1);
            setIconStyle("discount_currency_icon_left",-1);
         }
         if(_SafeStr_8125)
         {
            setIconStyle("total_currency_icon_right",-1);
            setIconStyle("discount_currency_icon_right",-1);
         }
         else
         {
            setIconStyle("total_currency_icon_right",data.activityPointType);
            setIconStyle("discount_currency_icon_right",data.activityPointType);
         }
         _SafeStr_9709 = true;
      }
      
      private function updatePriceIndicators() : void
      {
         if(_SafeStr_8676)
         {
            setElementText("total_currency_value_left",(data.quantity * data.priceCredits).toString());
            setElementText("discount_currency_value_left",(data.quantity * data.priceCredits - data.discountPriceCredits).toString());
         }
         if(_SafeStr_8125)
         {
            setElementText("total_currency_value_right",(data.quantity * data.priceCredits).toString());
            setElementText("discount_currency_value_right",(data.quantity * data.priceCredits - data.discountPriceCredits).toString());
         }
         else
         {
            setElementText("total_currency_value_right",(data.quantity * data.priceActivityPoints).toString());
            setElementText("discount_currency_value_right",(data.quantity * data.priceActivityPoints - data.discountPriceActivityPoints).toString());
         }
      }
      
      private function updateStrikeThroughElements() : void
      {
         var _loc4_:ITextWindow = ITextWindow(_window.findChildByName("total_currency_value_left"));
         var _loc2_:int = _loc4_.x + _loc4_.width - _loc4_.textWidth;
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(_window.findChildByName("striketrough_total_currency_left"));
         _loc5_.x = _loc2_ - 4;
         _loc5_.width = 4 + _loc4_.textWidth + 20;
         var _loc1_:ITextWindow = ITextWindow(_window.findChildByName("total_currency_value_right"));
         var _loc3_:int = _loc1_.x + _loc1_.width - _loc1_.textWidth;
         var _loc6_:_SafeCls_5986 = _SafeCls_5986(_window.findChildByName("striketrough_total_currency_right"));
         _loc6_.x = _loc3_ - 4;
         _loc6_.width = 4 + _loc1_.textWidth + 20;
      }
      
      private function setElementText(param1:String, param2:String) : void
      {
         _window.findChildByName(param1).caption = param2;
      }
      
      private function setElementBitmap(param1:String, param2:String) : void
      {
         var _loc4_:_SafeCls_6139 = _SafeCls_6139(_window.findChildByName(param1));
         var _loc3_:BitmapData = BitmapData(_catalog.assets.getAssetByName(param2).content);
         HabboCatalogUtils.replaceCenteredImage(_loc4_,_loc3_);
      }
      
      private function setIconStyle(param1:String, param2:int) : void
      {
         var _loc3_:_SafeCls_5959 = _window.findChildByName(param1);
         _loc3_.style = _SafeCls_6093.getIconStyleFor(param2,_catalog,false);
      }
      
      private function setLeftColumnVisibility(param1:Boolean) : void
      {
         var _loc2_:Array = ["discount_currency_icon_left","discount_currency_value_left","total_currency_icon_left","striketrough_total_currency_left","total_currency_value_left"];
         for each(var _loc3_ in _loc2_)
         {
            _window.findChildByName(_loc3_).visible = param1;
         }
      }
      
      private function startSplashAnimation() : void
      {
         var _loc1_:_SafeCls_6139 = _SafeCls_6139(_window.findChildByName("icon_splash_bitmap"));
         _loc1_.bitmap = new BitmapData(_loc1_.width,_loc1_.height,true,0);
         starAnimationTimerEvent(new TimerEvent("timer"));
         _SafeStr_7992.start();
      }
      
      private function starAnimationTimerEvent(param1:TimerEvent) : void
      {
         var _loc2_:_SafeCls_6139 = null;
         var _loc3_:IAsset = null;
         if(_window != null)
         {
            _loc2_ = _SafeCls_6139(_window.findChildByName("icon_splash_bitmap"));
            _loc3_ = _catalog.assets.getAssetByName("bundle_discount_star_" + _starAnimationOffset);
            HabboCatalogUtils.replaceCenteredImage(_loc2_,BitmapData(_loc3_.content),BitmapDataAsset(_loc3_).rectangle);
            if(++_starAnimationOffset > 7)
            {
               _starAnimationOffset = 0;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_7992 = "_-V1p"
 * @identifier _SafeStr_8125 = "_-O2i"
 * @identifier _SafeStr_8676 = "_-f1D"
 * @identifier _SafeStr_8908 = "_-L1S"
 * @identifier _SafeStr_8915 = "_-y1S"
 * @identifier _SafeStr_9709 = "_-r1q"
 * @identifier _SafeStr_10271 = "_-d1S"
 * @identifier _SafeStr_10361 = "_-02V"
 * @identifier _SafeStr_10377 = "_-31U"
 * @identifier _SafeStr_10419 = "_-F2b"
 * @identifier _SafeStr_10486 = "_-51R"
 * @identifier _SafeStr_10550 = "_-IB"
 * @identifier _SafeStr_10557 = "_-ai"
 * @identifier _SafeStr_10600 = "_-E1h"
 * @identifier _SafeStr_10883 = "_-F2e"
 */
