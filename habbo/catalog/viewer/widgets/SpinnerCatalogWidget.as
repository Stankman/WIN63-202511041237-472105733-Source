package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class SpinnerCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private static const SPIN_BUTTONDOWN_HOLD_VALUE_STEP_DELAY_MS:int = 75;
      
      private static const _SafeStr_10398:int = 35;
      
      private var _catalog:HabboCatalog;
      
      private var _value:int = 1;
      
      private var _SafeStr_7614:int = 1;
      
      private var _SafeStr_8132:int = 100;
      
      private var _SafeStr_7363:Timer;
      
      private var _SafeStr_9014:Boolean = false;
      
      private var _SafeStr_8941:Boolean = false;
      
      private var _SafeStr_7881:Boolean = false;
      
      private var _SafeStr_8419:int = 1;
      
      private var _SafeStr_8404:Array = new Array(0);
      
      private var _promoInfo:_SafeCls_5959;
      
      public function SpinnerCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_7363 != null)
            {
               _SafeStr_7363.stop();
               _SafeStr_7363 = null;
            }
            events.removeEventListener("CWSE_RESET",onRequestResetEvent);
            events.removeEventListener("CWSE_SHOW",onShowEvent);
            events.removeEventListener("CWSE_HIDE",onHideEvent);
            events.removeEventListener("CWSE_SET_MAX",onSetMaxEvent);
            events.removeEventListener("CWSE_SET_MIN",onSetMinEvent);
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("spinnerWidget");
         window.visible = false;
         if(!_catalog.multiplePurchaseEnabled)
         {
            return true;
         }
         window.procedure = spinnerWindowProcedure;
         var _loc1_:ITextFieldWindow = window.findChildByName("text_value") as ITextFieldWindow;
         if(_loc1_)
         {
            _loc1_.addEventListener("WKE_KEY_UP",onInputEvent);
         }
         events.addEventListener("CWSE_RESET",onRequestResetEvent);
         events.addEventListener("CWSE_SHOW",onShowEvent);
         events.addEventListener("CWSE_HIDE",onHideEvent);
         events.addEventListener("CWSE_SET_MAX",onSetMaxEvent);
         events.addEventListener("CWSE_SET_MIN",onSetMinEvent);
         _SafeStr_7363 = new Timer(75);
         _SafeStr_7363.addEventListener("timer",onSpinnerTimerEvent);
         _promoInfo = window.findChildByName("promo.info");
         return true;
      }
      
      private function refresh() : void
      {
         _value = Math.max(_value,_SafeStr_7614);
         _value = Math.min(_value,_SafeStr_8132);
         events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_VALUE_CHANGED",_value));
         setValueText(_value.toString());
         if(_promoInfo && _catalog.bundleDiscountEnabled)
         {
            var _loc1_:int = _catalog.utils.getDiscountItemsCount(_value);
            window.findChildByName("discountContainer").visible = 0 > 0;
            _catalog.localization.registerParameter("shop.bonus.items.count","amount",(0).toString());
         }
      }
      
      private function onRequestResetEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         _value = param1.value;
         if(param1.skipSteps != null)
         {
            _SafeStr_8404 = param1.skipSteps;
         }
         refresh();
      }
      
      private function onShowEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         window.visible = true;
      }
      
      private function onHideEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         window.visible = false;
      }
      
      private function onSetMaxEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         _SafeStr_8132 = param1.value;
      }
      
      private function onSetMinEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         _SafeStr_7614 = param1.value;
      }
      
      private function onSpinnerTimerEvent(param1:TimerEvent) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_7881 = true;
         if(_SafeStr_9014)
         {
            increaseValue();
            if(_value - _SafeStr_8419 > 35)
            {
               increaseValue();
            }
         }
         if(_SafeStr_8941)
         {
            decreaseValue();
            if(_SafeStr_8419 - _value > 35)
            {
               decreaseValue();
            }
         }
         refresh();
      }
      
      private function increaseValue() : void
      {
         var _loc1_:int = _value + 1;
         while(_SafeStr_8404.indexOf(_loc1_) != -1)
         {
            _loc1_++;
         }
         _value = _loc1_;
      }
      
      private function decreaseValue() : void
      {
         var _loc1_:int = _value - 1;
         while(_SafeStr_8404.indexOf(_loc1_) != -1)
         {
            _loc1_--;
         }
         _value = _loc1_;
      }
      
      private function setValueText(param1:String) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.findChildByName("text_value") is ITextFieldWindow)
         {
            if(_window.findChildByName("text_value").caption.length > 0)
            {
               _window.findChildByName("text_value").caption = param1;
            }
         }
         else
         {
            _window.findChildByName("text_value").caption = param1;
         }
      }
      
      private function spinnerWindowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959 = null) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1.type != "WME_CLICK" && param1.type != "WME_DOWN" && param1.type != "WME_UP" && param1.type != "WME_UP_OUTSIDE")
         {
            return;
         }
         switch(param1.target.name)
         {
            case "button_less":
               switch(param1.type)
               {
                  case "WME_DOWN":
                     _SafeStr_8941 = true;
                     _SafeStr_8419 = _value;
                     _SafeStr_7363.start();
                     break;
                  case "WME_UP":
                  case "WME_UP_OUTSIDE":
                     _SafeStr_8941 = false;
                     _SafeStr_7363.stop();
                     break;
                  case "WME_CLICK":
                     if(!_SafeStr_7881)
                     {
                        decreaseValue();
                     }
                     refresh();
                     _SafeStr_7881 = false;
               }
               break;
            case "button_more":
               switch(param1.type)
               {
                  case "WME_DOWN":
                     _SafeStr_9014 = true;
                     _SafeStr_8419 = _value;
                     _SafeStr_7363.start();
                     break;
                  case "WME_UP":
                  case "WME_UP_OUTSIDE":
                     _SafeStr_9014 = false;
                     _SafeStr_7363.stop();
                     break;
                  case "WME_CLICK":
                     if(!_SafeStr_7881)
                     {
                        increaseValue();
                     }
                     refresh();
                     _SafeStr_7881 = false;
               }
         }
      }
      
      private function onInputEvent(param1:WindowKeyboardEvent) : void
      {
         _value = parseInt(param1.target.caption);
         refresh();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_7363 = "_-fb"
 * @identifier _SafeStr_7614 = "_-B1O"
 * @identifier _SafeStr_7881 = "_-i1Z"
 * @identifier _SafeStr_8132 = "_-S1S"
 * @identifier _SafeStr_8404 = "_-BS"
 * @identifier _SafeStr_8419 = "_-PX"
 * @identifier _SafeStr_8941 = "_-41w"
 * @identifier _SafeStr_9014 = "_-B2c"
 * @identifier _SafeStr_10398 = "_-L20"
 */
