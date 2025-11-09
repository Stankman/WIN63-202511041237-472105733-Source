package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_156._SafeCls_1275;
   import _SafePkg_156._SafeCls_963;
   import com.sulake.core.window.*;
   import com.sulake.core.window.components.*;
   import com.sulake.core.window.events.*;
   import com.sulake.habbo.navigator.*;
   import flash.geom.Point;
   
   public class GuestRoomListCtrl implements IViewCtrl
   {
      
      protected var _navigator:HabboNavigator;
      
      private var _content:_SafeCls_5986;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_6976:RoomPopupCtrl;
      
      private var _SafeStr_7239:IScrollbarWindow;
      
      protected var _SafeStr_7903:UserCountRenderer;
      
      private var _SafeStr_8605:_SafeCls_5986;
      
      private var _SafeStr_9498:int;
      
      private var _SafeStr_9579:Boolean;
      
      private var _SafeStr_9880:int;
      
      private var _showRoomNumbers:Boolean;
      
      public function GuestRoomListCtrl(param1:HabboNavigator, param2:int, param3:Boolean)
      {
         super();
         _navigator = param1;
         _SafeStr_9880 = param2;
         _showRoomNumbers = param3;
         _SafeStr_6976 = new RoomPopupCtrl(_navigator,5,-5);
         _SafeStr_7903 = new UserCountRenderer(_navigator);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6976)
         {
            _SafeStr_6976.dispose();
            _SafeStr_6976 = null;
         }
         if(_SafeStr_7903)
         {
            _SafeStr_7903.dispose();
            _SafeStr_7903 = null;
         }
      }
      
      public function set content(param1:_SafeCls_5986) : void
      {
         _content = param1;
         _SafeStr_2134 = _content ? IItemListWindow(_content.findChildByName("item_list")) : null;
         _SafeStr_7239 = _content ? IScrollbarWindow(_content.findChildByName("scroller")) : null;
         if(param1 == null && _SafeStr_6976)
         {
            _SafeStr_6976.closePopup();
         }
      }
      
      public function get content() : _SafeCls_5986
      {
         return _content;
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         var _loc3_:Array = getRooms();
         var _loc1_:int = getVisibleEntryCount();
         _SafeStr_2134.autoArrangeItems = false;
         _loc4_ = 0;
         while(true)
         {
            if(_loc4_ < _loc3_.length)
            {
               refreshEntry(true,_loc4_,_loc3_[_loc4_]);
            }
            else
            {
               _loc2_ = refreshEntry(false,_loc4_,null);
               if(_loc2_)
               {
                  break;
               }
            }
            _loc4_++;
         }
         _SafeStr_2134.autoArrangeItems = true;
         if(_SafeStr_7239 != null && getVisibleEntryCount() != _loc1_)
         {
            _SafeStr_7239.scrollV = 0;
         }
         if(_content.findChildByName("no_rooms_found"))
         {
            _content.findChildByName("no_rooms_found").visible = _loc3_.length < 1;
         }
      }
      
      private function getVisibleEntryCount() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_2134.numListItems)
         {
            if(_SafeStr_2134.getListItemAt(_loc2_).visible)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      protected function getListEntry(param1:int) : _SafeCls_5986
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(_navigator.getXmlWindow("grs_guest_room_details_phase_one"));
         _loc2_.background = true;
         _loc2_.addEventListener("WME_MOVE",onMouseMove);
         _loc2_.addEventListener("WME_OVER",onMouseOver);
         _loc2_.addEventListener("WME_OUT",onMouseOut);
         _loc2_.addEventListener("WME_CLICK",onMouseClick);
         _loc2_.setParamFlag(1,true);
         _loc2_.setParamFlag(128,true);
         _loc2_.color = getBgColor(param1);
         _loc2_.tags.push(param1);
         if(_showRoomNumbers)
         {
            _loc3_ = 20;
            _loc2_.findChildByName("roomname").x = _loc2_.findChildByName("roomname").x + _loc3_;
            _loc2_.findChildByName("roomname").width = _loc2_.findChildByName("roomname").width - _loc3_;
         }
         return _loc2_;
      }
      
      protected function getBgColor(param1:int) : uint
      {
         return param1 % 2 != 0 ? 4294967295 : 4292797682;
      }
      
      private function refreshEntry(param1:Boolean, param2:int, param3:_SafeCls_1994) : Boolean
      {
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2134.getListItemAt(param2));
         if(_loc4_ == null)
         {
            if(!param1)
            {
               return true;
            }
            _loc4_ = getListEntry(param2);
            _SafeStr_2134.addListItem(_loc4_);
            var _loc5_:Boolean = true;
         }
         Util.hideChildren(_loc4_);
         if(param1)
         {
            refreshEntryDetails(_loc4_,param3);
            _loc4_.visible = true;
            _loc4_.height = 17;
         }
         else
         {
            _loc4_.height = 0;
            _loc4_.visible = false;
         }
         return false;
      }
      
      protected function refreshEntryDetails(param1:_SafeCls_5986, param2:_SafeCls_1994) : void
      {
         param1.visible = true;
         Util.hideChildren(param1);
         refreshFavouriteIcon(param1,param2);
         var _loc3_:String = param2.doorMode == 1 || param2.doorMode == 2 || param2.doorMode == 3 ? "group_base_icon" : "group_base_icon_no_doormode";
         _navigator.refreshButton(param1,_loc3_,param2.habboGroupId > 0,null,0,"group_base_icon");
         _navigator.refreshButton(param1,"home",isHome(param2),null,0);
         _navigator.refreshButton(param1,"doormode_doorbell_small",param2.doorMode == 1,null,0);
         _navigator.refreshButton(param1,"doormode_password_small",param2.doorMode == 2,null,0);
         _navigator.refreshButton(param1,"doormode_invisible_small",param2.doorMode == 3,null,0);
         if(_showRoomNumbers)
         {
            param1.findChildByName("room_number").visible = true;
            param1.findChildByName("room_number").caption = param1.tags[0] + 2 + ".";
         }
         refreshRoomName(param1,param2);
         _SafeStr_7903.refreshUserCount(param2.maxUserCount,param1,param2.userCount,"${navigator.usercounttooltip.users}",308,2);
         param1.name = "guestroom_" + param2.ownerName + "_" + param2.roomName;
      }
      
      private function refreshRoomName(param1:_SafeCls_5986, param2:_SafeCls_1994) : void
      {
         var _loc4_:ITextWindow = ITextWindow(param1.getChildByName("roomname"));
         _loc4_.visible = true;
         var _loc3_:Boolean = param1.findChildByName("home").visible || Boolean(param1.findChildByName("favourite").visible) || Boolean(param1.findChildByName("make_favourite").visible);
         Util.cutTextToWidth(_loc4_,param2.roomName,_loc3_ ? _loc4_.width - 20 : _loc4_.width);
      }
      
      protected function onMouseMove(param1:_SafeCls_5966) : void
      {
         this.checkFastHorizontalMove(param1);
      }
      
      protected function onMouseOver(param1:_SafeCls_5966) : void
      {
         var _loc3_:_SafeCls_5959 = param1.target;
         if(_SafeStr_6976.visible && _SafeStr_9579)
         {
            return;
         }
         hilite(_SafeCls_5986(_loc3_));
         var _loc2_:int = int(_loc3_.tags[0]);
         var _loc4_:_SafeCls_1994 = getRoomAt(_loc2_);
         if(_loc4_ == null)
         {
            return;
         }
         _SafeStr_6976.room = _loc4_;
         _SafeStr_6976.showPopup(_loc3_);
      }
      
      public function getRooms() : Array
      {
         return _navigator == null || _navigator.data == null || _navigator.data.guestRoomSearchResults == null || _navigator.data.guestRoomSearchResults.rooms == null ? [] : _navigator.data.guestRoomSearchResults.rooms;
      }
      
      private function getRoomAt(param1:int) : _SafeCls_1994
      {
         return getRooms()[param1];
      }
      
      protected function onMouseOut(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target;
         if(Util.containsMouse(_loc2_))
         {
            return;
         }
         var _loc3_:int = int(_loc2_.tags[0]);
         _loc2_.color = getBgColor(_loc3_);
         _SafeStr_6976.closePopup();
      }
      
      protected function onMouseClick(param1:_SafeCls_5966) : void
      {
         var _loc5_:_SafeCls_5959 = param1.target;
         var _loc4_:int = int(_loc5_.tags[0]);
         var _loc2_:_SafeCls_1994 = getRoomAt(_loc4_);
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.ownerName != _navigator.sessionData.userName)
         {
            if(_loc2_.habboGroupId != 0)
            {
               _navigator.goToPrivateRoom(_loc2_.flatId);
               return;
            }
            var _loc3_:Point = new Point((param1 as WindowMouseEvent).stageX,(param1 as WindowMouseEvent).stageY);
            switch(_loc2_.doorMode - 1)
            {
               case 0:
                  _navigator.doorbell.show(_loc2_,null);
                  return;
               case 1:
                  _navigator.passwordInput.show(_loc2_,null);
                  return;
            }
         }
         beforeEnterRoom(_loc4_);
         _navigator.goToRoom(_loc2_.flatId,true,"",_loc4_);
         _SafeStr_6976.hideInstantly();
      }
      
      public function beforeEnterRoom(param1:int) : void
      {
      }
      
      private function refreshFavouriteIcon(param1:_SafeCls_5986, param2:_SafeCls_1994) : void
      {
         var _loc4_:Boolean = _navigator.data.isRoomFavourite(param2.flatId);
         var _loc3_:Boolean = isHome(param2);
         refreshRegion(param1,"make_favourite",!_loc4_ && !_loc3_,onAddFavouriteClick);
         refreshRegion(param1,"favourite",_loc4_ && !_loc3_,onRemoveFavouriteClick);
      }
      
      private function isHome(param1:_SafeCls_1994) : Boolean
      {
         return param1.flatId == _navigator.data.homeRoomId;
      }
      
      private function refreshRegion(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:Function) : void
      {
         var _loc5_:IRegionWindow = param1.findChildByName(param2) as IRegionWindow;
         if(!_loc5_)
         {
            return;
         }
         if(!param3)
         {
            _loc5_.visible = false;
            if(_loc5_.hasEventListener("WME_CLICK"))
            {
               _loc5_.removeEventListener("WME_CLICK",param4);
            }
         }
         else
         {
            _loc5_.addEventListener("WME_CLICK",param4);
            _loc5_.visible = true;
            _navigator.refreshButton(_loc5_,param2,param3,null,0);
         }
      }
      
      private function onRemoveFavouriteClick(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_5959 = param1.target;
         if(_loc3_ == null || _loc3_.parent == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1994 = getRoomAt(_loc3_.parent.tags[0]);
         if(_loc2_ == null)
         {
            return;
         }
         _navigator.send(new _SafeCls_1275(_loc2_.flatId));
      }
      
      private function onAddFavouriteClick(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_5959 = param1.target;
         if(_loc3_ == null || _loc3_.parent == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1994 = getRoomAt(int(_loc3_.parent.tags[0]));
         if(_loc2_ == null)
         {
            return;
         }
         _navigator.send(new _SafeCls_963(_loc2_.flatId));
      }
      
      private function hilite(param1:_SafeCls_5986) : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_8605 != null && !_SafeStr_8605.disposed)
         {
            _loc2_ = int(_SafeStr_8605.tags[0]);
            _SafeStr_8605.color = getBgColor(_loc2_);
         }
         _SafeStr_8605 = param1;
         param1.color = 4288861930;
      }
      
      private function checkFastHorizontalMove(param1:_SafeCls_5966) : void
      {
         var _loc3_:WindowMouseEvent = WindowMouseEvent(param1);
         var _loc2_:int = Math.abs(_SafeStr_9498 - _loc3_.stageX);
         _SafeStr_9498 = _loc3_.stageX;
         _SafeStr_9579 = _loc2_ > 2;
      }
      
      public function get roomPopupCtrl() : RoomPopupCtrl
      {
         return _SafeStr_6976;
      }
      
      public function get navigator() : HabboNavigator
      {
         return _navigator;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_963 = "_-d6"
 * @identifier _SafeCls_1275 = "_-Ff"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_6976 = "_-C1V"
 * @identifier _SafeStr_7239 = "_-WG"
 * @identifier _SafeStr_7903 = "_-GJ"
 * @identifier _SafeStr_8605 = "_-i"
 * @identifier _SafeStr_9498 = "_-02u"
 * @identifier _SafeStr_9579 = "_-i1W"
 * @identifier _SafeStr_9880 = "_-L1Y"
 */
