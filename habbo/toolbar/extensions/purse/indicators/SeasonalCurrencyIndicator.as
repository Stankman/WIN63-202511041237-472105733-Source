package com.sulake.habbo.toolbar.extensions.purse.indicators
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.localization._SafeCls_51;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.purse.PurseEvent;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.toolbar.extensions.purse.CurrencyIndicatorBase;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.ColorConverter;
   import flash.events.IEventDispatcher;
   
   public class SeasonalCurrencyIndicator extends CurrencyIndicatorBase
   {
      
      private static const BG_COLOR_LIGHT:uint = 4286084205;
      
      private static const BG_COLOR_DARK:uint = 4283781966;
      
      private var _catalog:IHabboCatalog;
      
      private var _SafeStr_3589:int = -1;
      
      private var _toolbar:HabboToolbar;
      
      public function SeasonalCurrencyIndicator(param1:HabboToolbar, param2:_SafeCls_4295, param3:_SafeCls_55, param4:IHabboCatalog, param5:_SafeCls_51)
      {
         super(param2,param3);
         _toolbar = param1;
         _catalog = param4;
         this.bgColorLight = 4286084205;
         this.bgColorDark = 4283781966;
         this.textElementName = "amount";
         this.amountZeroText = param5.getLocalization("purse.snowflakes.zero.amount.text","Info");
         createWindow("purse_indicator_seasonal_xml",null);
         setAmount(0);
         param1.extensionView.attachExtension("purse_seasonal_currency",window,5);
         registerUpdateEvents(param4.events);
         initializeCurrencyLayouts();
      }
      
      private function initializeCurrencyLayouts() : void
      {
         var _loc3_:int = displayedActivityPointType;
         var _loc5_:IIconWindow = IIconWindow(window.findChildByName("seasonal_icon"));
         _loc5_.style = _SafeCls_6093.getIconStyleFor(_loc3_,_toolbar,true);
         _loc5_.fitToSize();
         var _loc2_:ITextWindow = ITextWindow(window.findChildByName("seasonal_name"));
         _loc2_.text = _catalog.getActivityPointName(_loc3_);
         _loc2_.textColor = currencyTextColor;
         var _loc1_:_SafeCls_6057 = _SafeCls_6057(window.findChildByName("seasonal_bg"));
         _loc1_.color = currencyBackgroundColor;
         var _loc4_:_SafeCls_6057 = _SafeCls_6057(window.findChildByName("change_overlay"));
         _loc4_.color = currencyBackgroundColor;
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(!param1)
         {
            return;
         }
         param1.addEventListener("catalog_purse_activity_point_balance",onBalance);
      }
      
      override protected function onContainerClick(param1:WindowMouseEvent) : void
      {
         _catalog.openCatalogPage(catalogPageName);
      }
      
      public function onBalance(param1:PurseEvent) : void
      {
         if(param1.activityPointType == displayedActivityPointType)
         {
            setAmount(param1.balance);
            if(_SafeStr_3589 != -1)
            {
               animateChange(_SafeStr_3589,param1.balance);
            }
            _SafeStr_3589 = param1.balance;
         }
      }
      
      override protected function setAmount(param1:int, param2:int = -1) : void
      {
         var _loc3_:String = param1.toString();
         if(param1 == 0)
         {
            _loc3_ = this.amountZeroText;
            setTextUnderline(true);
         }
         else
         {
            setTextUnderline(false);
         }
         setText(_loc3_);
      }
      
      public function get displayedActivityPointType() : int
      {
         return _toolbar.getInteger("seasonalcurrencyindicator.currency",1);
      }
      
      private function get seasonalCurrencyId() : String
      {
         return _toolbar.getProperty("seasonalcurrency.id." + displayedActivityPointType);
      }
      
      private function get catalogPageName() : String
      {
         return _toolbar.getProperty("seasonalcurrencyindicator.page");
      }
      
      private function get currencyColor() : String
      {
         return _toolbar.getProperty("seasonalcurrency." + seasonalCurrencyId + ".color");
      }
      
      private function get currencyBackgroundColor() : uint
      {
         return ColorConverter.hexToUint(_toolbar.getProperty("seasonalcurrency.preset." + currencyColor + ".border"));
      }
      
      private function get currencyTextColor() : uint
      {
         return ColorConverter.hexToUint(_toolbar.getProperty("seasonalcurrency.preset." + currencyColor + ".font"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-12t"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeStr_3589 = "_-Wv"
 */
