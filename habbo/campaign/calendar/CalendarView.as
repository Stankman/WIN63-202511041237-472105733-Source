package com.sulake.habbo.campaign.calendar
{
   import _SafePkg_1336._SafeCls_1960;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.campaign.HabboCampaigns;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.utils.IModalDialog;
   import flash.display.BitmapData;
   import flash.display.Stage;
   import flash.events.Event;
   
   public class CalendarView implements _SafeCls_5993
   {
      
      private static const MARGIN:int = 75;
      
      private var _SafeStr_2452:HabboCampaigns;
      
      private var _SafeStr_6750:IModalDialog;
      
      private var _SafeStr_6990:int = -1;
      
      private var _itemsOnScreen:int;
      
      public function CalendarView(param1:HabboCampaigns, param2:_SafeCls_4295)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_6750 = param2.buildModalDialogFromXML(XML(_SafeStr_2452.assets.getAssetByName("campaign_calendar_xml").content));
         if(!_SafeStr_6750 || !_SafeStr_6750.rootWindow || !itemList)
         {
            return;
         }
         var _loc3_:_SafeCls_5986 = itemList.getListItemAt(0) as _SafeCls_5986;
         itemList.removeListItems();
         itemList.disableAutodrag = true;
         var _loc6_:int = calendarData.campaignDays;
         var _loc7_:int = 0;
         while(0 < _loc6_)
         {
            var _loc5_:_SafeCls_5986 = CalendarItem.populateItem(_loc3_,calendarData,0);
            _loc5_.procedure = onInput;
            itemList.addListItem(null);
            _loc7_++;
         }
         var _loc4_:Stage = _SafeStr_2452.context.displayObjectContainer.stage;
         _loc4_.addEventListener("resize",onResize);
         window.procedure = onInput;
         onResize(null);
         setSelectedIndex(_SafeStr_2452.calendarData.currentDay);
      }
      
      public function dispose() : void
      {
         var _loc1_:Stage = null;
         if(_SafeStr_6750 != null)
         {
            _loc1_ = _SafeStr_2452.context.displayObjectContainer.stage;
            _loc1_.removeEventListener("resize",onResize);
            _SafeStr_6750.dispose();
            _SafeStr_6750 = null;
         }
      }
      
      public function setReceivedProduct(param1:_SafeCls_6043, param2:String = null) : void
      {
         setInfoText("${campaign.calendar.heading.product.received}",param1.name);
         updateThumbnail(param2);
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         updateThumbnail(param2);
      }
      
      private function updateThumbnail(param1:Object) : void
      {
         var _loc2_:_SafeCls_5986 = itemList.getListItemAt(_SafeStr_6990) as _SafeCls_5986;
         if(!_loc2_)
         {
            return;
         }
         CalendarItem.updateThumbnail(_loc2_,param1);
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function hide() : void
      {
         _SafeStr_2452.hideCalendar();
      }
      
      private function onResize(param1:Event) : void
      {
         var _loc2_:Stage = _SafeStr_2452.context.displayObjectContainer.stage;
         _itemsOnScreen = Math.floor((_loc2_.stageWidth - 75 * 2) / (itemWidth + itemGap));
         _SafeStr_6750.rootWindow.width = calculateItemListWidth(_itemsOnScreen);
         var _loc3_:_SafeCls_5959 = window.findChildByName("btn_forward");
         if(_loc3_)
         {
            _loc3_.x = scrollerWidth - window.findChildByName("btn_back").x - _loc3_.width;
         }
         _loc3_ = window.findChildByName("calendar_scrollbar");
         if(_loc3_)
         {
            _loc3_.width = scrollerWidth;
         }
         window.center();
         if(_SafeStr_6990 > -1)
         {
            setSelectedIndex(_SafeStr_6990);
         }
      }
      
      private function onInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:int = 0;
         if(param1.type != "WME_DOWN")
         {
            return;
         }
         switch(param2.name)
         {
            case "btn_present":
               _loc3_ = itemList.getListItemIndex(param1.target.parent);
               if(_loc3_ < 0)
               {
                  return;
               }
               if(_loc3_ != _SafeStr_6990)
               {
                  setSelectedIndex(_loc3_);
                  break;
               }
               _SafeStr_2452.openPackage(_SafeStr_6990);
               break;
            case "btn_back":
               setSelectedIndex(_SafeStr_6990 - 1);
               break;
            case "btn_forward":
               setSelectedIndex(_SafeStr_6990 + 1);
               break;
            case "btn_force_open":
               _SafeStr_2452.openPackageAsStaff(_SafeStr_6990);
               break;
            case "header_button_close":
               hide();
         }
      }
      
      private function setSelectedIndex(param1:int) : void
      {
         if(param1 < 0 || param1 >= calendarData.campaignDays)
         {
            return;
         }
         _SafeStr_6990 = param1;
         itemList.scrollH = calculateCenteredItemScrollH(_SafeStr_6990);
         var _loc6_:int = 0;
         while(0 < calendarData.campaignDays)
         {
            var _loc2_:_SafeCls_5986 = itemList.getListItemAt(0) as _SafeCls_5986;
            CalendarItem.updateState(null,calendarData,0,param1);
            _loc6_++;
         }
         CalendarSpinnerUtil.createGradients(this,_SafeStr_6990);
         if(_SafeStr_2452.isAnyRoomController)
         {
            var _loc7_:_SafeCls_5973 = window.findChildByName("btn_force_open") as _SafeCls_5973;
            _loc7_.visible = true;
         }
         var _loc3_:int = CalendarItem.resolveDayState(calendarData,param1);
         if(_SafeStr_6990 < 0)
         {
            setInfoText(null,null);
         }
         else
         {
            switch(_loc3_ - 1)
            {
               case 0:
                  var _loc5_:String = "${campaign.calendar.info.unlocked}";
                  break;
               case 1:
                  _loc5_ = "${campaign.calendar.info.available.desktop}";
                  break;
               case 2:
                  _loc5_ = "${campaign.calendar.info.expired}";
                  break;
               case 3:
                  _loc5_ = "${campaign.calendar.info.future}";
            }
            var _loc4_:String = _SafeStr_2452.localizationManager.getLocalization("campaign.calendar.heading.day") || "";
            _loc4_ = _loc4_.replace("%number%",_SafeStr_6990 + 1);
            setInfoText(null,null);
         }
      }
      
      private function setInfoText(param1:String, param2:String) : void
      {
         (window.findChildByName("info_heading") as ITextWindow).text = param1 || "";
         (window.findChildByName("info_body") as ITextWindow).text = param2 || "";
      }
      
      private function startItemWiggle(param1:int) : void
      {
      }
      
      public function get window() : _SafeCls_6138
      {
         return _SafeStr_6750 ? _SafeStr_6750.rootWindow as _SafeCls_6138 : null;
      }
      
      private function getItemIndexAt(param1:int) : int
      {
         return Math.floor((itemList.scrollH * itemList.maxScrollH + param1) / ((itemList.maxScrollH + scrollerWidth) / itemList.numListItems));
      }
      
      private function calculateCenteredItemScrollH(param1:int) : Number
      {
         return (calculateItemListWidth(param1) - (scrollerWidth - itemWidth) * 0.5) / itemList.maxScrollH;
      }
      
      public function calculateItemListWidth(param1:int) : Number
      {
         return param1 * itemWidth + Math.max(0,param1 - 1) * itemGap;
      }
      
      public function get itemList() : IItemListWindow
      {
         return window ? window.findChildByName("calendar_itemlist") as IItemListWindow : null;
      }
      
      public function get itemWidth() : int
      {
         return itemList && itemList.numListItems > 0 ? itemList.getListItemAt(0).width : 0;
      }
      
      public function get itemGap() : int
      {
         return itemList ? itemList.spacing : 0;
      }
      
      public function get scrollerWidth() : int
      {
         return window && window.content ? window.content.width : 0;
      }
      
      private function get calendarData() : _SafeCls_1960
      {
         return _SafeStr_2452.calendarData;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1960 = "_-Z1X"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_1336 = "_-V1E"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6750 = "_-ew"
 * @identifier _SafeStr_6990 = "_-am"
 */
