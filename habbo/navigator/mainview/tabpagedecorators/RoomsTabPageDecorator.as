package com.sulake.habbo.navigator.mainview.tabpagedecorators
{
   import _SafePkg_174._SafeCls_2059;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events.*;
   import com.sulake.habbo.navigator.HabboNavigator;
   
   public class RoomsTabPageDecorator implements ITabPageDecorator
   {
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_3352:_SafeCls_6144;
      
      private var _SafeStr_8674:Boolean = false;
      
      public function RoomsTabPageDecorator(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function refreshCustomContent(param1:_SafeCls_5986) : void
      {
         var _loc3_:_SafeCls_5986 = param1.getChildByName("rooms_header") as _SafeCls_5986;
         if(_SafeStr_3352 == null || Boolean(_SafeStr_3352.disposed))
         {
            _SafeStr_3352 = _SafeCls_6144(_loc3_.findChildByName("roomCtgFilter"));
            prepareRoomCategories();
            _SafeStr_3352.addEventListener("WE_SELECTED",onFilterSelected);
         }
         _loc3_.visible = true;
      }
      
      public function prepareRoomCategories() : void
      {
         if(_SafeStr_3352 == null || Boolean(_SafeStr_3352.disposed))
         {
            return;
         }
         var _loc1_:Array = [_navigator.getText("navigator.navisel.popularrooms"),_navigator.getText("navigator.navisel.highestscore")];
         _SafeStr_8674 = _navigator.context.configuration.getBoolean("navigator.2014.personalized.navigator");
         if(_SafeStr_8674)
         {
            _loc1_.push(_navigator.getText("navigator.navisel.recommendedrooms"));
         }
         for each(var _loc2_ in _navigator.data.visibleCategories)
         {
            _loc1_.push(_loc2_.nodeName);
         }
         _SafeStr_3352.populate(_loc1_);
         _SafeStr_3352.selection = defaultSelection;
      }
      
      private function get defaultSelection() : int
      {
         return _SafeStr_8674 ? 2 : 0;
      }
      
      public function tabSelected() : void
      {
         if(_SafeStr_3352 != null && !_SafeStr_3352.disposed)
         {
            _SafeStr_3352.removeEventListener("WE_SELECTED",onFilterSelected);
            _SafeStr_3352.selection = defaultSelection;
            _SafeStr_3352.addEventListener("WE_SELECTED",onFilterSelected);
         }
      }
      
      public function refreshFooter(param1:_SafeCls_5986) : void
      {
         _navigator.officialRoomEntryManager.refreshAdFooter(param1);
      }
      
      public function navigatorOpenedWhileInTab() : void
      {
         startSearch();
      }
      
      private function onFilterSelected(param1:_SafeCls_5966) : void
      {
         startSearch();
      }
      
      private function startSearch() : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_2059 = null;
         var _loc1_:int = 0;
         var _loc2_:int = _SafeStr_3352 && !_SafeStr_3352.disposed ? _SafeStr_3352.selection : defaultSelection;
         _SafeCls_48.log("Room filter changed: " + _loc2_);
         if(_loc2_ == 0)
         {
            _navigator.mainViewCtrl.startSearch(2,1);
         }
         else if(_loc2_ == 1)
         {
            _navigator.mainViewCtrl.startSearch(2,2);
         }
         else if(_loc2_ == 2 && _SafeStr_8674)
         {
            _navigator.mainViewCtrl.startSearch(2,22);
         }
         else
         {
            _loc3_ = 2;
            if(_SafeStr_8674)
            {
               _loc3_++;
            }
            _loc4_ = _navigator.data.visibleCategories[_loc2_ - _loc3_];
            if(_loc4_ == null)
            {
               _SafeCls_48.log("No fc found: " + _loc2_ + ", " + _navigator.data.visibleCategories.length);
               return;
            }
            _loc1_ = _loc4_.nodeId;
            _SafeCls_48.log("Searching with catId: " + _loc1_);
            _navigator.mainViewCtrl.startSearch(2,1,"" + _loc1_);
         }
         if(_SafeStr_3352 && !_SafeStr_3352.disposed)
         {
            _navigator.trackNavigationDataPoint(_SafeStr_3352.enumerateSelection()[_SafeStr_3352.selection],"category.view");
         }
      }
      
      public function get filterCategory() : String
      {
         return _SafeStr_3352 && !_SafeStr_3352.disposed ? _SafeStr_3352.enumerateSelection()[_SafeStr_3352.selection] : null;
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
 * @identifier _SafeCls_2059 = "_-Dq"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_3352 = "_-81C"
 * @identifier _SafeStr_8674 = "_-N22"
 */
