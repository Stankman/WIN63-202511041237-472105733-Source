package com.sulake.habbo.catalog.offers
{
   import _SafePkg_1398._SafeCls_1397;
   import _SafePkg_232._SafeCls_825;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class OfferCenter implements IOfferCenter, _SafeCls_47
   {
      
      private static const PROVIDER_POLLING_FREQUENCY:int = 1800000;
      
      private var _disposed:Boolean;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _catalog:IHabboCatalog;
      
      private var _offerExtension:IOfferExtension;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7878:IOfferProvider;
      
      private var _providers:Vector.<IOfferProvider>;
      
      private var _SafeStr_2838:Vector.<OfferReward>;
      
      private var _SafeStr_8396:_SafeCls_5959;
      
      private var _SafeStr_7522:Timer;
      
      private var _offerRewardDeliveredMessageEvent:_SafeCls_825;
      
      public function OfferCenter(param1:_SafeCls_4295, param2:_SafeCls_55, param3:IHabboCatalog)
      {
         super();
         _windowManager = param1;
         _assets = param2;
         _catalog = param3;
         _offerRewardDeliveredMessageEvent = new _SafeCls_825(onOfferRewardDelivered);
         _catalog.connection.addMessageEvent(_offerRewardDeliveredMessageEvent);
         _providers = new Vector.<IOfferProvider>(0);
         _providers.push(new SupersonicProvider(this));
         _providers.push(new SponsorPayProvider(this));
         _SafeStr_2838 = new Vector.<OfferReward>(0);
         _SafeStr_7522 = new Timer(1800000);
         _SafeStr_7522.addEventListener("timer",onPollTimer);
         _SafeStr_7522.start();
         onPollTimer(null);
      }
      
      private function onPollTimer(param1:TimerEvent) : void
      {
         if(_providers == null)
         {
            return;
         }
         for each(var _loc2_ in _providers)
         {
            if(_loc2_.enabled)
            {
               _loc2_.load();
            }
         }
      }
      
      private function getNextProvider() : IOfferProvider
      {
         if(_providers == null)
         {
            return null;
         }
         for each(var _loc1_ in _providers)
         {
            if(_loc1_.enabled && _loc1_.videoAvailable)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      private function onOfferRewardDelivered(param1:_SafeCls_825) : void
      {
         var _loc2_:_SafeCls_1397 = param1.getParser();
         addReward(_loc2_.name,_loc2_.contentType,_loc2_.classId);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_providers != null)
         {
            for each(var _loc1_ in _providers)
            {
               _loc1_.dispose();
            }
            _providers = null;
         }
         if(_SafeStr_7522 != null)
         {
            _SafeStr_7522.stop();
            _SafeStr_7522 = null;
         }
         _catalog.connection.removeMessageEvent(_offerRewardDeliveredMessageEvent);
         _offerRewardDeliveredMessageEvent = null;
         _SafeStr_2838 = null;
         _offerExtension = null;
         _windowManager = null;
         _catalog = null;
         _assets = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set offerExtension(param1:IOfferExtension) : void
      {
         _offerExtension = param1;
      }
      
      public function showRewards() : void
      {
         hide();
         _window = _windowManager.buildFromXML(_assets.getAssetByName("offer_center_xml").content as XML) as _SafeCls_5986;
         _window.procedure = windowProcedure;
         _window.center();
         _SafeStr_8396 = IItemListWindow(_window.findChildByName("reward_list")).removeListItemAt(0);
         populateRewardList();
      }
      
      public function showVideo() : void
      {
         if(_SafeStr_7878 != null)
         {
            _SafeStr_7878.showVideo();
         }
      }
      
      public function get showingVideo() : Boolean
      {
         return _SafeStr_7878 != null && _SafeStr_7878.showingPopup;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK" || !visible)
         {
            return;
         }
         var _loc3_:* = param2.name;
         if("header_button_close" === _loc3_)
         {
            hide();
         }
      }
      
      private function hide() : void
      {
         if(_window != null)
         {
            _SafeStr_8396.dispose();
            _SafeStr_8396 = null;
            _window.dispose();
            _window = null;
         }
      }
      
      private function addReward(param1:String, param2:String, param3:int) : void
      {
         var _loc4_:OfferReward = new OfferReward(param1,param2,param3);
         _SafeStr_2838.unshift(_loc4_);
         if(visible)
         {
            IItemListWindow(_window.findChildByName("reward_list")).addListItemAt(createRewardItem(_loc4_),0);
         }
         else if(_offerExtension != null)
         {
            _offerExtension.indicateRewards();
         }
      }
      
      public function get configuration() : _SafeCls_53
      {
         return _catalog as _SafeCls_53;
      }
      
      public function updateVideoStatus() : void
      {
         if(_offerExtension != null)
         {
            _SafeStr_7878 = getNextProvider();
            _offerExtension.indicateVideoAvailable(_SafeStr_7878 != null && _SafeStr_7878.videoAvailable);
         }
      }
      
      private function populateRewardList() : void
      {
         if(!visible)
         {
            return;
         }
         var _loc2_:IItemListWindow = _window.findChildByName("reward_list") as IItemListWindow;
         _loc2_.destroyListItems();
         for each(var _loc1_ in _SafeStr_2838)
         {
            _loc2_.addListItem(createRewardItem(_loc1_));
         }
      }
      
      private function createRewardItem(param1:OfferReward) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5986 = _SafeStr_8396.clone() as _SafeCls_5986;
         _loc2_.findChildByName("reward_date").caption = new Date().toLocaleString();
         _loc2_.findChildByName("reward_name").caption = param1.name;
         _catalog.displayProductIcon(param1.contentType,param1.classId,_SafeCls_6139(_loc2_.findChildByName("reward_icon")));
         return _loc2_;
      }
      
      private function get visible() : Boolean
      {
         return _window != null && !_window.disposed && Boolean(_window.visible);
      }
      
      public function showSuccess() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_825 = "_-N5"
 * @identifier _SafeCls_1397 = "_-K26"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_1398 = "_-Vr"
 * @identifier _SafeStr_2838 = "_-K2Q"
 * @identifier _SafeStr_7522 = "_-62Z"
 * @identifier _SafeStr_7878 = "_-D1n"
 * @identifier _SafeStr_8396 = "_-z17"
 */
