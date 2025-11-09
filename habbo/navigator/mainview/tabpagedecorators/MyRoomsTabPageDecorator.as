package com.sulake.habbo.navigator.mainview.tabpagedecorators
{
   import _SafePkg_156._SafeCls_717;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events.*;
   import com.sulake.habbo.navigator.HabboNavigator;
   
   public class MyRoomsTabPageDecorator implements ITabPageDecorator
   {
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_3352:_SafeCls_6144;
      
      private const SUB_ITEMS:Array = [[5,"navigator.navisel.myrooms"],[4,"navigator.navisel.wherearemyfriends"],[3,"navigator.navisel.myfriendsrooms"],[18,"navigator.navisel.roomswithrights"],[19,"navigator.navisel.mygroups"],[6,"navigator.navisel.myfavourites"],[7,"navigator.navisel.visitedrooms"],[23,""]];
      
      public function MyRoomsTabPageDecorator(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function refreshCustomContent(param1:_SafeCls_5986) : void
      {
         var _loc3_:_SafeCls_5986 = param1.getChildByName("me_header") as _SafeCls_5986;
         if(_SafeStr_3352 == null || Boolean(_SafeStr_3352.disposed))
         {
            _SafeStr_3352 = _SafeCls_6144(_loc3_.findChildByName("meSubNavi"));
            prepareSubNavi();
            _SafeStr_3352.addEventListener("WE_SELECTED",onFilterSelected);
         }
         _loc3_.visible = true;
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
         var _loc2_:_SafeCls_5986 = param1.getChildByName("me_footer") as _SafeCls_5986;
         var _loc3_:_SafeCls_5959 = _loc2_.findChildByName("create_room_but");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onCreateRoomClick);
         }
         _navigator.refreshButton(_loc2_,"create_room",true,null,0);
         _loc2_.visible = true;
      }
      
      public function navigatorOpenedWhileInTab() : void
      {
         startSearch();
      }
      
      private function onCreateRoomClick(param1:_SafeCls_5966) : void
      {
         _navigator.send(new _SafeCls_717());
      }
      
      private function prepareSubNavi() : void
      {
         if(_SafeStr_3352 == null || Boolean(_SafeStr_3352.disposed))
         {
            return;
         }
         var _loc2_:Array = [];
         for each(var _loc1_ in SUB_ITEMS)
         {
            _loc2_.push(_navigator.getText(_loc1_[1]));
         }
         _SafeStr_3352.populate(_loc2_);
         _SafeStr_3352.selection = 0;
      }
      
      private function onFilterSelected(param1:_SafeCls_5966) : void
      {
         startSearch();
         var _loc2_:_SafeCls_5959 = param1.target;
         if(_loc2_ is _SafeCls_6144)
         {
            _navigator.trackNavigationDataPoint(_SafeCls_6144(_loc2_).enumerateSelection()[_SafeCls_6144(_loc2_).selection],"category.view");
         }
      }
      
      private function startSearch() : void
      {
         var _loc1_:int = int(_SafeStr_3352 == null || Boolean(_SafeStr_3352.disposed) ? 0 : _SafeStr_3352.selection);
         _navigator.mainViewCtrl.startSearch(3,getSearchTypeForIndex(_loc1_));
      }
      
      private function getSearchTypeForIndex(param1:int) : int
      {
         if(param1 <= SUB_ITEMS.length)
         {
            return SUB_ITEMS[param1][0];
         }
         return SUB_ITEMS[0][0];
      }
      
      public function get filterCategory() : String
      {
         return _SafeStr_3352 && !_SafeStr_3352.disposed ? _SafeStr_3352.enumerateSelection()[_SafeStr_3352.selection] : null;
      }
      
      public function setSubSelection(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         if(!_SafeStr_3352 || Boolean(_SafeStr_3352.disposed))
         {
            return;
         }
         var _loc4_:int = _SafeStr_3352.numMenuItems;
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = SUB_ITEMS[_loc3_];
            if(_loc2_[0] == param1)
            {
               _SafeStr_3352.selection = _loc3_;
               return;
            }
            _loc3_++;
         }
         _SafeStr_3352.selection = 0;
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
 * @identifier _SafeCls_717 = "_-N1W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafeStr_3352 = "_-81C"
 */
