package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_215._SafeCls_571;
   import _SafePkg_168._SafeCls_919;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   import com.sulake.habbo.session.product._SafeCls_4306;
   import com.sulake.habbo.window.widgets._SafeCls_6201;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class NextLimitedRareCountdownWidget implements ILandingViewWidget, _SafeCls_4306, ISettingsAwareWidget
   {
      
      private static const REFRESH_PERIOD_IN_MILLIS:Number = 30000;
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_2783:int = 0;
      
      private var _SafeStr_2521:int;
      
      private var _offerId:int;
      
      private var _SafeStr_2550:String;
      
      private var _lastRequestTime:Date;
      
      private var _SafeStr_7192:Timer;
      
      public function NextLimitedRareCountdownWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_7192 != null)
            {
               _SafeStr_7192.stop();
               _SafeStr_7192 = null;
            }
            _landingView = null;
            _container = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_5986(_landingView.getXmlWindow("next_ltd_available"));
         _container.findChildByName("get").procedure = onOpenCatalogButton;
         _container.findChildByName("catalogue_button").procedure = onOpenCatalogButton;
         _container.visible = false;
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_919(onLimitedOfferAppearingNextMessage));
         requestLimitedOfferAppearingNextMessage(null);
      }
      
      private function requestLimitedOfferAppearingNextMessage(param1:TimerEvent) : void
      {
         if(!_landingView.getBoolean("next.limited.rare.countdown.widget.disabled"))
         {
            _landingView.communicationManager.connection.send(new _SafeCls_571());
         }
      }
      
      public function refresh() : void
      {
         if(_lastRequestTime == null || _lastRequestTime.time + 30000 < new Date().time)
         {
            requestLimitedOfferAppearingNextMessage(null);
            _lastRequestTime = new Date();
         }
      }
      
      public function get container() : _SafeCls_5959
      {
         return _container;
      }
      
      public function productDataReady() : void
      {
         refreshContent();
      }
      
      private function refreshContent() : void
      {
         if(disposed)
         {
            return;
         }
         if(_landingView.getProductData(_SafeStr_2550,this) != null)
         {
            _container.findChildByName("get").caption = _landingView.getProductData(_SafeStr_2550,this).name;
         }
         if(_SafeStr_2521 >= 0)
         {
            _container.visible = true;
            _container.findChildByName("get").visible = true;
            _container.findChildByName("countdown").visible = false;
         }
         else if(_SafeStr_2783 > 0)
         {
            _container.visible = true;
            _container.findChildByName("get").visible = false;
            _container.findChildByName("countdown").visible = true;
         }
         else
         {
            _container.visible = false;
         }
         refreshTimer();
      }
      
      private function refreshTimer() : void
      {
         var _loc1_:_SafeCls_6062 = _SafeCls_6062(_container.findChildByName("countdown"));
         var _loc2_:_SafeCls_6201 = _SafeCls_6201(_loc1_.widget);
         _loc2_.seconds = _SafeStr_2783;
         _loc2_.running = true;
      }
      
      private function setModeSwitchTimer(param1:int) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         if(_SafeStr_7192 != null)
         {
            _SafeStr_7192.stop();
            _SafeStr_7192 = null;
         }
         _SafeStr_7192 = new Timer((param1 + 1) * 1000,1);
         _SafeStr_7192.addEventListener("timer",requestLimitedOfferAppearingNextMessage);
         _SafeStr_7192.start();
      }
      
      private function onLimitedOfferAppearingNextMessage(param1:_SafeCls_919) : void
      {
         _SafeStr_2783 = param1.getParser().appearsInSeconds;
         _SafeStr_2521 = param1.getParser().pageId;
         _offerId = param1.getParser().offerId;
         _SafeStr_2550 = param1.getParser().productType;
         refreshContent();
         setModeSwitchTimer(_SafeStr_2783);
      }
      
      private function onOpenCatalogButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.catalog.openCatalogPageById(_SafeStr_2521,_offerId,"NORMAL");
            _landingView.tracking.trackGoogle("landingView","click_goToNextLimitedCatalogPage");
         }
      }
      
      public function set settings(param1:CommonWidgetSettings) : void
      {
         WidgetContainerLayout.applyCommonWidgetSettings(_container,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_571 = "_-p1U"
 * @identifier _SafeCls_919 = "_-sq"
 * @identifier _SafeCls_4306 = "_-yy"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6201 = "_-N2Y"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafeStr_2521 = "_-72p"
 * @identifier _SafeStr_2550 = "_-V1U"
 * @identifier _SafeStr_2783 = "_-kP"
 * @identifier _SafeStr_7192 = "_-K2p"
 */
