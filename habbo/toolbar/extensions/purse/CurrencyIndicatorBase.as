package com.sulake.habbo.toolbar.extensions.purse
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.utils._SafeCls_569;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CurrencyIndicatorBase implements _SafeCls_6114
   {
      
      protected static const _SafeStr_10647:int = 0;
      
      protected static const _SafeStr_10329:int = 1;
      
      private static const _SafeStr_10790:Number = 0.025;
      
      protected var _window:_SafeCls_5986;
      
      protected var _windowManager:_SafeCls_4295;
      
      protected var _assets:_SafeCls_55;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_8505:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_9821:uint;
      
      private var _SafeStr_10028:uint;
      
      private var _textElementName:String;
      
      private var _SafeStr_6910:Vector.<String> = new Vector.<String>();
      
      private var _SafeStr_9752:uint;
      
      private var _SafeStr_9527:String = null;
      
      private var _SafeStr_9311:uint = 0;
      
      private var _animOffset:int;
      
      private var _SafeStr_7297:Timer;
      
      private var _overlayTimer:Timer;
      
      private var _overlayPhase:Number;
      
      private var _overlayStartValue:int;
      
      private var _overlayEndValue:int;
      
      public function CurrencyIndicatorBase(param1:_SafeCls_4295, param2:_SafeCls_55)
      {
         super();
         _window = null;
         _windowManager = param1;
         _assets = param2;
         _SafeStr_7297 = null;
         _overlayTimer = new Timer(40);
         _overlayTimer.addEventListener("timer",onOverlayTimer);
      }
      
      protected function set bgColorLight(param1:uint) : void
      {
         _SafeStr_9821 = param1;
      }
      
      protected function set bgColorDark(param1:uint) : void
      {
         _SafeStr_10028 = param1;
      }
      
      protected function set textElementName(param1:String) : void
      {
         _textElementName = param1;
      }
      
      protected function set iconAnimationDelay(param1:uint) : void
      {
         _SafeStr_9752 = param1;
      }
      
      protected function set amountZeroText(param1:String) : void
      {
         _SafeStr_9527 = param1;
      }
      
      protected function get amountZeroText() : String
      {
         return _SafeStr_9527;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_overlayTimer != null)
         {
            _overlayTimer.stop();
            _overlayTimer = null;
         }
         if(_SafeStr_7297)
         {
            _SafeStr_7297.stop();
            _SafeStr_7297 = null;
         }
         if(_SafeStr_6910)
         {
            _SafeStr_6910 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _disposed = true;
      }
      
      public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
      }
      
      public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
      }
      
      protected function onContainerClick(param1:WindowMouseEvent) : void
      {
      }
      
      protected function createWindow(param1:String, param2:String) : void
      {
         var _loc3_:XmlAsset = _assets.getAssetByName(param1) as XmlAsset;
         if(_loc3_)
         {
            _window = _windowManager.buildFromXML(_loc3_.content as XML,1) as _SafeCls_5986;
            if(_window)
            {
               _window.addEventListener("WME_CLICK",onContainerClick);
               _window.addEventListener("WME_OVER",onContainerMouseOver);
               _window.addEventListener("WME_OUT",onContainerMouseOut);
               var _loc4_:Array = [];
               if(_window.groupChildrenWithTag("ICON",null,-1) == 1)
               {
                  _SafeStr_8505 = null[0] as IStaticBitmapWrapperWindow;
                  setIconBitmap(param2);
               }
            }
         }
      }
      
      protected function animateIcon(param1:int) : void
      {
         _SafeStr_9311 = param1;
         if(_SafeStr_8505 && _SafeStr_6910.length > 0)
         {
            if(_SafeStr_9311 == 0)
            {
               _animOffset = 0;
            }
            else
            {
               _animOffset = _SafeStr_6910.length - 1;
            }
            _SafeStr_7297 = new Timer(_SafeStr_9752,_SafeStr_6910.length);
            _SafeStr_7297.addEventListener("timer",onAnimationTimer);
            _SafeStr_7297.addEventListener("timerComplete",onAnimationTimerComplete);
            _SafeStr_7297.start();
            onAnimationTimer(null);
         }
      }
      
      protected function setAmount(param1:int, param2:int = -1) : void
      {
         setText(param1.toString());
      }
      
      protected function setText(param1:String) : void
      {
         if(_window)
         {
            _window.findChildByName(_textElementName).caption = param1;
         }
      }
      
      protected function setTextUnderline(param1:Boolean) : void
      {
         if(_window)
         {
            ITextWindow(_window.findChildByName(_textElementName)).underline = param1;
         }
      }
      
      protected function set iconAnimationSequence(param1:Array) : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in param1)
         {
            _SafeStr_6910.push(_loc2_);
         }
      }
      
      private function onAnimationTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_8505 && _SafeStr_6910.length > 0)
         {
            setIconBitmap(_SafeStr_6910[_animOffset]);
            if(_SafeStr_9311 == 0)
            {
               _animOffset = _animOffset + 1;
               _animOffset = _animOffset < _SafeStr_6910.length ? _animOffset : _SafeStr_6910.length - 1;
            }
            else
            {
               _animOffset = _animOffset - 1;
               _animOffset = _animOffset >= 0 ? _animOffset : 0;
            }
         }
      }
      
      private function onAnimationTimerComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_6910.length > 0)
         {
            setIconBitmap(_SafeStr_6910[0]);
         }
      }
      
      private function setIconBitmap(param1:String) : void
      {
         if(_SafeStr_8505)
         {
            _SafeStr_8505.assetUri = param1;
         }
      }
      
      private function onContainerMouseOver(param1:WindowMouseEvent) : void
      {
         _window.findChildByTag("BGCOLOR").color = _SafeStr_9821;
      }
      
      private function onContainerMouseOut(param1:WindowMouseEvent) : void
      {
         _window.findChildByTag("BGCOLOR").color = _SafeStr_10028;
      }
      
      protected function animateChange(param1:int, param2:int) : void
      {
         _overlayPhase = 0;
         _overlayStartValue = param1;
         _overlayEndValue = param2;
         if(_window != null)
         {
            var _loc3_:_SafeCls_5959 = _window.findChildByName("change");
         }
         _overlayTimer.start();
         onOverlayTimer(null);
      }
      
      private function onOverlayTimer(param1:TimerEvent) : void
      {
         var _loc3_:Number = Math.pow(_overlayPhase - 0.5,3) * 4 + 0.5;
         setAmount(int(_SafeCls_569.lerp(Math.max(0,_overlayPhase * 2 - 1),_overlayStartValue,_overlayEndValue)));
         var _loc2_:_SafeCls_5986 = _window.findChildByName("change_overlay") as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.visible = true;
         _loc2_.blend = 1 - Math.abs(0.5 - _loc3_) * 2;
         _loc2_.x = _SafeCls_569.lerp(_loc3_,0,_window.width - _loc2_.width);
         _overlayPhase += 0.025;
         if(_overlayPhase >= 1)
         {
            _loc2_.visible = false;
            _overlayTimer.stop();
            setAmount(_overlayEndValue);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_569 = "_-H1k"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6114 = "_-ob"
 * @identifier _SafeStr_6910 = "_-I1C"
 * @identifier _SafeStr_7297 = "_-4s"
 * @identifier _SafeStr_8505 = "_-Y1h"
 * @identifier _SafeStr_9311 = "_-3J"
 * @identifier _SafeStr_9527 = "_-8g"
 * @identifier _SafeStr_9752 = "_-42M"
 * @identifier _SafeStr_9821 = "_-Y1W"
 * @identifier _SafeStr_10028 = "_-n1W"
 * @identifier _SafeStr_10329 = "_-WN"
 * @identifier _SafeStr_10647 = "_-G1o"
 * @identifier _SafeStr_10790 = "_-Y1Q"
 */
