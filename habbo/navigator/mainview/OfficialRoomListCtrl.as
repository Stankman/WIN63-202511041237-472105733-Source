package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_174._SafeCls_1972;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.*;
   import com.sulake.habbo.navigator.*;
   
   public class OfficialRoomListCtrl implements IViewCtrl
   {
      
      private var _navigator:HabboNavigator;
      
      private var _content:_SafeCls_5986;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_8175:PromotedRoomsListCtrl;
      
      public function OfficialRoomListCtrl(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_8175 = new PromotedRoomsListCtrl(_navigator);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8175 != null)
         {
            _SafeStr_8175.dispose();
            _SafeStr_8175 = null;
         }
      }
      
      public function set content(param1:_SafeCls_5986) : void
      {
         _content = param1;
         _SafeStr_2134 = _content ? IItemListWindow(_content.findChildByName("item_list_official")) : null;
      }
      
      public function get content() : _SafeCls_5986
      {
         return _content;
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc5_:* = false;
         var _loc3_:_SafeCls_5986 = null;
         var _loc1_:Boolean = false;
         var _loc2_:Array = this.getVisibleEntries();
         _SafeStr_2134.autoArrangeItems = false;
         refreshPromotedRooms();
         _loc4_ = 0;
         while(true)
         {
            _loc5_ = _loc4_ % 2 != 0;
            _loc3_ = _SafeCls_5986(_SafeStr_2134.getListItemAt(_loc4_ + 1));
            if(_loc4_ < _loc2_.length)
            {
               refreshEntry(true,_loc5_,_loc3_,_loc2_[_loc4_]);
            }
            else
            {
               _loc1_ = refreshEntry(false,_loc5_,_loc3_,null);
               if(_loc1_)
               {
                  break;
               }
            }
            _loc4_++;
         }
         _SafeStr_2134.autoArrangeItems = true;
      }
      
      private function getVisibleEntries() : Array
      {
         var _loc2_:Array = _navigator.data.officialRooms.entries;
         var _loc1_:Array = [];
         var _loc4_:int = 0;
         for each(var _loc3_ in _loc2_)
         {
            if(_loc3_.folderId > 0)
            {
               if(_loc3_.folderId == _loc4_)
               {
                  _loc1_.push(_loc3_);
               }
            }
            else
            {
               _loc4_ = int(_loc3_.open ? _loc3_.index : 0);
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      private function refreshEntry(param1:Boolean, param2:Boolean, param3:_SafeCls_5986, param4:_SafeCls_1972) : Boolean
      {
         if(param3 == null)
         {
            if(!param1)
            {
               return true;
            }
            param3 = _navigator.officialRoomEntryManager.createEntry(param2);
            _SafeStr_2134.addListItem(param3);
         }
         _navigator.officialRoomEntryManager.refreshEntry(param3,param1,param4);
         return false;
      }
      
      private function refreshPromotedRooms() : void
      {
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2134.getListItemAt(0));
         _SafeStr_8175.refresh(_loc1_,_navigator.data.promotedRooms.entries);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1972 = "_-z1G"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_8175 = "_-51h"
 */
