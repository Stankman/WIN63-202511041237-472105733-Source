package com.sulake.habbo.catalog.clubcenter
{
   import _SafePkg_215._SafeCls_941;
   import _SafePkg_168._SafeCls_1095;
   import _SafePkg_162._SafeCls_495;
   import _SafePkg_162._SafeCls_2065;
   import _SafePkg_166._SafeCls_478;
   import _SafePkg_1432._SafeCls_1441;
   import _SafePkg_512._SafeCls_811;
   import _SafePkg_1357._SafeCls_1851;
   import _SafePkg_689._SafeCls_688;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.clubcenter.util.BadgeResolver;
   import com.sulake.habbo.catalog.offers.IOfferCenter;
   import com.sulake.habbo.catalog.offers.IOfferExtension;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.Stage;
   import flash.utils.getTimer;
   
   public class HabboClubCenter extends _SafeCls_54 implements ILinkEventTracker, IOfferExtension
   {
      
      private static const USE_FAKE_DATA:Boolean = false;
      
      private static const DATA_UPDATE_INTERVAL_MSEC:int = 10000;
      
      private var _communicationManager:_SafeCls_59;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolbar:IHabboToolbar;
      
      private var _offerCenter:IOfferCenter;
      
      private var _SafeStr_9044:Boolean = false;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6543:ClubCenterView;
      
      private var _SafeStr_8322:ClubSpecialInfoBubbleView;
      
      private var _SafeStr_2158:_SafeCls_2065;
      
      private var _SafeStr_9848:int = -10000;
      
      private var _SafeStr_8256:Boolean = false;
      
      private var _SafeStr_2649:String;
      
      private var _SafeStr_3019:int;
      
      private var _SafeStr_8348:Vector.<_SafeCls_58>;
      
      public function HabboClubCenter(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_1095(onClubGiftInfo));
         addMessageEvent(new _SafeCls_495(onKickbackInfoMessageEvent));
         addMessageEvent(new _SafeCls_688(onBadges));
         context.addLinkEventTracker(this);
         if(getBoolean("offers.enabled") && getBoolean("offers.habboclub.enabled"))
         {
            _offerCenter = catalog.getOfferCenter(this);
         }
      }
      
      override public function dispose() : void
      {
         if(_messageEvents != null && _communicationManager != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         if(_sessionDataManager != null && _sessionDataManager.events)
         {
            _sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",onBadgeReady);
         }
         if(_offerCenter != null)
         {
            _offerCenter = null;
         }
         removeView();
         _SafeStr_2158 = null;
         _messageEvents = null;
         super.dispose();
      }
      
      public function get linkPattern() : String
      {
         return "habboUI/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 3)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            var _loc3_:* = _loc2_[2];
            if("hccenter" === _loc3_)
            {
               showClubCenter();
            }
         }
      }
      
      private function showClubCenter() : void
      {
         if(!_SafeStr_6543)
         {
            _SafeStr_6543 = new ClubCenterView(this,_windowManager,_sessionDataManager.figure);
         }
         if(updateNeeded())
         {
            updateData();
         }
         else
         {
            populate();
         }
         if(_offerCenter && _SafeStr_6543 && _SafeStr_9044)
         {
            _SafeStr_9044 = false;
            indicateVideoAvailable(true);
         }
      }
      
      public function removeView() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         removeBreakdown();
         _SafeStr_8256 = false;
      }
      
      public function removeBreakdown() : void
      {
         if(_SafeStr_8322)
         {
            _SafeStr_8322.dispose();
            _SafeStr_8322 = null;
         }
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _messageEvents.push(_communicationManager.addHabboConnectionMessageEvent(param1));
      }
      
      private function onKickbackInfoMessageEvent(param1:_SafeCls_495) : void
      {
         var _loc2_:_SafeCls_1851 = param1.getParser();
         _SafeStr_2158 = _loc2_.data;
         _SafeStr_8256 = false;
         _SafeStr_9848 = getTimer();
         populate();
      }
      
      private function onClubGiftInfo(param1:_SafeCls_1095) : void
      {
         _SafeStr_3019 = param1.getParser().giftsAvailable;
         populate();
      }
      
      private function onBadgeReady(param1:BadgeImageReadyEvent) : void
      {
         if(param1.badgeId != _SafeStr_2649 || !_sessionDataManager)
         {
            return;
         }
         _sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",onBadgeReady);
         populate();
      }
      
      public function onBadges(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1441 = (param1 as _SafeCls_688).getParser();
         if(_SafeStr_8348 == null)
         {
            _SafeStr_8348 = new Vector.<_SafeCls_58>(_loc3_.totalFragments,true);
         }
         var _loc4_:_SafeCls_58 = new _SafeCls_58();
         _loc4_.concatenate(_loc3_.currentFragment);
         var _loc2_:_SafeCls_58 = addMessageFragment(_loc4_,_loc3_.totalFragments,_loc3_.fragmentNo,_SafeStr_8348);
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_8348 = null;
         _SafeStr_2649 = BadgeResolver.resolveClubBadgeId(_loc2_.getKeys());
      }
      
      private function updateNeeded() : Boolean
      {
         return !_SafeStr_8256 && getTimer() - _SafeStr_9848 > 10000;
      }
      
      private function updateData() : void
      {
         _SafeStr_8256 = true;
         _communicationManager.connection.send(new _SafeCls_811());
         _communicationManager.connection.send(new _SafeCls_941());
         _communicationManager.connection.send(new _SafeCls_478());
      }
      
      private function populate() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dataReceived(_SafeStr_2158,getPurse(),getGiftsAvailable(),BadgeResolver.resolveBadgeBitmap(_SafeStr_2649,onBadgeReady,_sessionDataManager));
         }
      }
      
      private function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      private function getPurse() : _SafeCls_5994
      {
         return catalog != null ? catalog.getPurse() : null;
      }
      
      private function getGiftsAvailable() : int
      {
         return _SafeStr_3019;
      }
      
      public function get localization() : _SafeCls_52
      {
         return catalog != null ? catalog.localization : null;
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
      
      public function resolveClubStatus() : String
      {
         if(!catalog)
         {
            return "none";
         }
         var _loc1_:_SafeCls_5994 = getPurse();
         if(_loc1_.clubDays > 0)
         {
            return "active";
         }
         if(_loc1_.pastClubDays > 0 || _loc1_.pastVipDays > 0)
         {
            return "expired";
         }
         return "none";
      }
      
      public function openPurchasePage() : void
      {
         if(catalog)
         {
            catalog.openCatalogPage("hc_membership","NORMAL");
         }
      }
      
      public function openClubGiftPage() : void
      {
         if(catalog)
         {
            catalog.openCatalogPage("club_gifts","NORMAL");
         }
      }
      
      public function showPaydayBreakdownView() : void
      {
         if(_SafeStr_8322)
         {
            removeBreakdown();
            return;
         }
         _SafeStr_8322 = new ClubSpecialInfoBubbleView(this,_windowManager,_SafeStr_2158,_SafeStr_6543.getSpecialCalloutAnchor());
      }
      
      public function openPaydayHelpPage() : void
      {
         context.createLinkEvent("habbopages/hcpayday");
      }
      
      public function openHelpPage() : void
      {
         context.createLinkEvent("habbopages/habboclub");
      }
      
      public function processHotelLink(param1:String) : void
      {
         context.createLinkEvent(param1);
      }
      
      public function isKickbackEnabled() : Boolean
      {
         var _loc1_:String = getProperty("hccenter.activity.enabled");
         if(_loc1_ == null || _loc1_ == "")
         {
            return true;
         }
         return _loc1_ == "1" || _loc1_ == "true";
      }
      
      public function get stage() : Stage
      {
         return context && context.displayObjectContainer ? context.displayObjectContainer.stage : null;
      }
      
      public function getOffers() : void
      {
         _catalog.getHabboClubOffers(3);
      }
      
      public function get offerCenter() : IOfferCenter
      {
         return _offerCenter;
      }
      
      public function indicateRewards() : void
      {
      }
      
      public function indicateVideoAvailable(param1:Boolean) : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.setVideoOfferButtonVisibility(param1,_offerCenter != null && !_offerCenter.showingVideo);
         }
         else
         {
            _SafeStr_9044 = param1;
         }
      }
      
      private function addMessageFragment(param1:_SafeCls_58, param2:int, param3:int, param4:Vector.<_SafeCls_58>) : _SafeCls_58
      {
         if(param2 == 1)
         {
            return param1;
         }
         param4[param3] = param1;
         for each(var _loc5_ in param4)
         {
            if(_loc5_ == null)
            {
               return null;
            }
         }
         var _loc6_:_SafeCls_58 = new _SafeCls_58();
         for each(var _loc7_ in param4)
         {
            _loc6_.concatenate(_loc7_);
            _loc7_.dispose();
         }
         param4 = null;
         return _loc6_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_478 = "_-l1f"
 * @identifier _SafeCls_495 = "_-qJ"
 * @identifier _SafeCls_688 = "_-4"
 * @identifier _SafeCls_811 = "_-j1K"
 * @identifier _SafeCls_941 = "_-g1x"
 * @identifier _SafeCls_1095 = "_-M1P"
 * @identifier _SafeCls_1441 = "_-tO"
 * @identifier _SafeCls_1851 = "_-bL"
 * @identifier _SafeCls_2065 = "_-qK"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafePkg_512 = "_-A2Z"
 * @identifier _SafePkg_689 = "_-S1u"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafePkg_1432 = "_-81"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2649 = "_-vB"
 * @identifier _SafeStr_3019 = "_-02D"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8256 = "_-h1F"
 * @identifier _SafeStr_8322 = "_-2N"
 * @identifier _SafeStr_8348 = "_-F2F"
 * @identifier _SafeStr_9044 = "_-h1p"
 * @identifier _SafeStr_9848 = "_-L2A"
 */
