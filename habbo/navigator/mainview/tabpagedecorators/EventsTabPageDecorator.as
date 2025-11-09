package com.sulake.habbo.navigator.mainview.tabpagedecorators
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNavigator;
   
   public class EventsTabPageDecorator implements ITabPageDecorator
   {
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_3352:_SafeCls_6144;
      
      public function EventsTabPageDecorator(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function refreshCustomContent(param1:_SafeCls_5986) : void
      {
         var _loc2_:_SafeCls_5986 = param1.getChildByName("room_ad_header") as _SafeCls_5986;
         if(_SafeStr_3352 == null || Boolean(_SafeStr_3352.disposed))
         {
            _SafeStr_3352 = _loc2_.getChildByName("roomAdFilter") as _SafeCls_6144;
            prepareFilter();
            _SafeStr_3352.addEventListener("WE_SELECTED",onFilterSelected);
         }
         _loc2_.visible = true;
      }
      
      public function tabSelected() : void
      {
         if(_SafeStr_3352 != null && !_SafeStr_3352.disposed)
         {
            _SafeStr_3352.removeEventListener("WE_SELECTED",onFilterSelected);
            _SafeStr_3352.selection = 0;
            _SafeStr_3352.addEventListener("WE_SELECTED",onFilterSelected);
         }
      }
      
      public function refreshFooter(param1:_SafeCls_5986) : void
      {
         var _loc2_:_SafeCls_5986 = param1.getChildByName("room_ads_footer") as _SafeCls_5986;
         var _loc3_:_SafeCls_5959 = _loc2_.findChildByName("get_event_but");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onGetEventClick);
         }
         _loc2_.visible = true;
      }
      
      public function navigatorOpenedWhileInTab() : void
      {
         startSearch();
      }
      
      private function prepareFilter() : void
      {
         if(_SafeStr_3352 == null || Boolean(_SafeStr_3352.disposed))
         {
            return;
         }
         var _loc1_:Array = [];
         _loc1_.push(_navigator.getText("navigator.roomad.topads"));
         _loc1_.push(_navigator.getText("navigator.roomad.newads"));
         _SafeStr_3352.populate(_loc1_);
         _SafeStr_3352.selection = 0;
      }
      
      private function onFilterSelected(param1:_SafeCls_5966) : void
      {
         startSearch();
      }
      
      private function onGetEventClick(param1:_SafeCls_5966) : void
      {
         _navigator.openCatalogRoomAdsPage();
      }
      
      private function startSearch() : void
      {
         var _loc1_:int = 16;
         if(_SafeStr_3352 != null && !_SafeStr_3352.disposed)
         {
            _loc1_ = getSearchType(_SafeStr_3352.selection);
         }
         _navigator.mainViewCtrl.startSearch(1,_loc1_);
      }
      
      private function getSearchType(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 16;
            case 1:
               return 17;
            default:
               _SafeCls_48.log("Invalid index when searching Room ad search type: " + param1);
               return 0;
         }
      }
      
      public function get filterCategory() : String
      {
         if(_SafeStr_3352 == null || Boolean(_SafeStr_3352.disposed))
         {
            return null;
         }
         return _SafeStr_3352.enumerateSelection()[_SafeStr_3352.selection];
      }
      
      public function setSubSelection(param1:int) : void
      {
      }
      
      public function processSearchParam(param1:String) : String
      {
         return param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeStr_3352 = "_-81C"
 */
