package com.sulake.habbo.catalog.targetedoffers
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.catalog.targetedoffers.data.TargetedOffer;
   import com.sulake.habbo.catalog.targetedoffers.util._SafeCls_6301;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class OfferView implements _SafeCls_47
   {
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_2452:OfferController;
      
      protected var _offer:TargetedOffer;
      
      protected var _SafeStr_6717:Timer;
      
      protected var _disposed:Boolean;
      
      protected var _SafeStr_7346:String;
      
      public function OfferView(param1:OfferController, param2:TargetedOffer)
      {
         super();
         _SafeStr_2452 = param1;
         _offer = param2;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_6717 != null)
         {
            _SafeStr_6717.stop();
            _SafeStr_6717 = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      protected function startUpdateTimer() : void
      {
         _SafeStr_6717 = new Timer(1000);
         _SafeStr_6717.addEventListener("timer",onUpdateTimer);
         _SafeStr_6717.start();
         updateRemainingTime();
      }
      
      protected function onUpdateTimer(param1:TimerEvent) : void
      {
         updateRemainingTime();
      }
      
      protected function updateRemainingTime() : void
      {
         setTimeLeft(_SafeCls_6301.getStringFromSeconds(_SafeStr_2452.catalog.localization,_offer.getSecondsRemaining()));
         if(_offer.getSecondsRemaining() == 0)
         {
            _SafeStr_2452.destroyView();
         }
      }
      
      protected function setTimeLeft(param1:String) : void
      {
         var _loc2_:ITextWindow = ITextWindow(_window.findChildByName("txt_time_left"));
         if(!_loc2_)
         {
            return;
         }
         _loc2_.text = _SafeStr_7346 != "" ? _SafeStr_7346.replace("%timeleft%",param1) : param1;
      }
      
      protected function getLocalization(param1:String, param2:String = null) : String
      {
         var _loc3_:String = _SafeStr_2452.catalog.localization.getLocalization(param1,param2 || param1);
         if(!_loc3_)
         {
            return null;
         }
         if(_offer)
         {
            _loc3_ = _loc3_.replace("%itemsleft%",_offer.purchaseLimit);
         }
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6301 = "_-KL"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6717 = "_-X11"
 * @identifier _SafeStr_7346 = "_-A2N"
 */
