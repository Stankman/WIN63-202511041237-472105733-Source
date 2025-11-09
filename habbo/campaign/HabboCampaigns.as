package com.sulake.habbo.campaign
{
   import _SafePkg_1336._SafeCls_1809;
   import _SafePkg_1336._SafeCls_1335;
   import _SafePkg_1336._SafeCls_1960;
   import _SafePkg_515._SafeCls_514;
   import _SafePkg_515._SafeCls_806;
   import _SafePkg_895._SafeCls_1164;
   import _SafePkg_895._SafeCls_894;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.campaign.calendar.CalendarView;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class HabboCampaigns extends _SafeCls_54 implements ILinkEventTracker
   {
      
      private var _communicationManager:_SafeCls_59;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _catalog:IHabboCatalog;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_7456:CalendarView;
      
      private var _SafeStr_6978:_SafeCls_1960;
      
      private var _SafeStr_8274:int = -1;
      
      private var _SafeStr_9322:Boolean = false;
      
      public function HabboCampaigns(param1:_SafeCls_65, param2:uint, param3:_SafeCls_55)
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
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         if(false)
         {
            _SafeStr_6978 = new _SafeCls_1960();
            _SafeStr_6978.campaignDays = 24;
            _SafeStr_6978.currentDay = 5;
            _SafeStr_6978.campaignName = "summer";
            _SafeStr_6978.openedDays = new <int>[0,1];
            _SafeStr_6978.missedDays = new <int>[2,3];
            showCalendar();
         }
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_894(onCampaignCalendarDataMessageEvent));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1164(onCampaignCalendarDoorOpenedMessageEvent));
         context.addLinkEventTracker(this);
      }
      
      private function onCampaignCalendarDataMessageEvent(param1:_SafeCls_894) : void
      {
         if(false)
         {
            return;
         }
         var _loc2_:_SafeCls_1809 = param1.getParser();
         _SafeStr_6978 = _loc2_.cloneData();
      }
      
      private function onCampaignCalendarDoorOpenedMessageEvent(param1:_SafeCls_1164) : void
      {
         var _loc2_:_SafeCls_1335 = param1.getParser();
         if(_loc2_.doorOpened)
         {
            showProductNotification(_loc2_.productName,_loc2_.customImage,_loc2_.furnitureClassName);
         }
      }
      
      public function openPackage(param1:int) : void
      {
         _SafeStr_8274 = param1;
         if(false)
         {
            showProductNotification("A1 KUMIANKKA","","duck");
         }
         else
         {
            _communicationManager.connection.send(new _SafeCls_806(_SafeStr_6978.campaignName,param1));
         }
      }
      
      public function openPackageAsStaff(param1:int) : void
      {
         _SafeStr_8274 = param1;
         if(false)
         {
            showProductNotification("hween_c15_evilcrystal2","targetedoffers/web_offer_credits_small.png","hween_c15_evilcrystal2");
         }
         else
         {
            _communicationManager.connection.send(new _SafeCls_514(_SafeStr_6978.campaignName,param1));
         }
      }
      
      private function showProductNotification(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:_SafeCls_6043 = _sessionDataManager.getProductData(param1);
         if(_loc4_ != null)
         {
            _SafeStr_6978.openedDays.push(_SafeStr_8274);
            _SafeStr_8274 = -1;
            if(param2 && param2 != "")
            {
               _SafeStr_7456.setReceivedProduct(_loc4_,getImageGalleryUrl() + param2);
            }
            else if(param3 && param3 != "")
            {
               _SafeStr_7456.setReceivedProduct(_loc4_);
               requestIconFromRoomEngine(_SafeStr_7456,param3);
            }
         }
      }
      
      private function requestIconFromRoomEngine(param1:_SafeCls_5993, param2:String) : _SafeCls_6123
      {
         var _loc4_:_SafeCls_5982 = null;
         _loc4_ = _sessionDataManager.getFloorItemDataByName(param2);
         if(_loc4_)
         {
            var _loc3_:_SafeCls_6123 = _roomEngine.getFurnitureIcon(_loc4_.id,param1);
         }
         else
         {
            _loc4_ = _sessionDataManager.getWallItemDataByName(param2);
            if(_loc4_)
            {
               _loc3_ = _roomEngine.getWallItemIcon(_loc4_.id,param1);
            }
         }
         return null;
      }
      
      public function get linkPattern() : String
      {
         return "openView/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "calendar")
         {
            showCalendar();
         }
      }
      
      private function showCalendar() : void
      {
         if(!_SafeStr_7456 && _SafeStr_6978)
         {
            _SafeStr_7456 = new CalendarView(this,_windowManager);
         }
      }
      
      public function hideCalendar() : void
      {
         if(_SafeStr_7456)
         {
            _SafeStr_7456.dispose();
            _SafeStr_7456 = null;
         }
      }
      
      private function getImageGalleryUrl() : String
      {
         return getProperty("image.library.url");
      }
      
      public function get calendarData() : _SafeCls_1960
      {
         return _SafeStr_6978;
      }
      
      public function get isAnyRoomController() : Boolean
      {
         return _sessionDataManager.isAnyRoomController;
      }
      
      public function get localizationManager() : _SafeCls_52
      {
         return _localizationManager;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_514 = "_-C9"
 * @identifier _SafeCls_806 = "_-K1k"
 * @identifier _SafeCls_894 = "_-Y4"
 * @identifier _SafeCls_1164 = "_-HX"
 * @identifier _SafeCls_1335 = "_-L2v"
 * @identifier _SafeCls_1809 = "_-118"
 * @identifier _SafeCls_1960 = "_-Z1X"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafePkg_515 = "_-Y1a"
 * @identifier _SafePkg_895 = "_-x1h"
 * @identifier _SafePkg_1336 = "_-V1E"
 * @identifier _SafeStr_6978 = "_-J9"
 * @identifier _SafeStr_7456 = "_-g1e"
 * @identifier _SafeStr_8274 = "_-m1B"
 * @identifier _SafeStr_9322 = "_-ug"
 */
