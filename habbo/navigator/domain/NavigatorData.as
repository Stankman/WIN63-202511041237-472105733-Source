package com.sulake.habbo.navigator.domain
{
   import _SafePkg_1436._SafeCls_1629;
   import _SafePkg_1361.*;
   import _SafePkg_174.*;
   import com.sulake.habbo.navigator.*;
   import com.sulake.habbo.navigator.roomsettings._SafeCls_6266;
   import flash.utils.Dictionary;
   
   public class NavigatorData
   {
      
      private static const MAX_HISTORY_LENGTH:int = 10;
      
      private var _navigator:HabboNavigator;
      
      private var _lastMsg:_SafeCls_1981;
      
      private var _SafeStr_7735:_SafeCls_2000;
      
      private var _SafeStr_10069:Boolean;
      
      private var _SafeStr_9058:Boolean;
      
      private var _SafeStr_7638:Boolean;
      
      private var _SafeStr_6544:int;
      
      private var _SafeStr_3263:int;
      
      private var _enteredGuestRoom:_SafeCls_1994;
      
      private var _SafeStr_9893:Boolean;
      
      private var _SafeStr_9965:int;
      
      private var _hotRoomPopupOpen:Boolean;
      
      private var _SafeStr_3596:int;
      
      private var _SafeStr_9920:Boolean;
      
      private var _SafeStr_7773:Array = [];
      
      private var _SafeStr_8456:Array = [];
      
      private var _SafeStr_8491:Array = [];
      
      private var _SafeStr_8613:Array = [];
      
      private var _SafeStr_10114:int;
      
      private var _SafeStr_9018:int;
      
      private var _SafeStr_8242:Dictionary = new Dictionary();
      
      private var _SafeStr_7392:Boolean;
      
      private var _SafeStr_9772:int;
      
      private var _SafeStr_3788:Boolean;
      
      private var _SafeStr_9747:Boolean;
      
      private var _SafeStr_9621:int = 0;
      
      private var _SafeStr_3081:_SafeCls_1972;
      
      private var _promotedRooms:_SafeCls_2013;
      
      private var _friendList:_SafeCls_6266 = new _SafeCls_6266();
      
      private var _SafeStr_8797:RoomSessionTags;
      
      private var _SafeStr_9860:_SafeCls_1984;
      
      public function NavigatorData(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function get canAddFavourite() : Boolean
      {
         return _enteredGuestRoom != null && !_SafeStr_7638;
      }
      
      public function get canEditRoomSettings() : Boolean
      {
         return _enteredGuestRoom != null && (_SafeStr_7638 || _navigator.sessionData.hasSecurity(5));
      }
      
      public function onRoomEnter(param1:_SafeCls_1629) : void
      {
         _enteredGuestRoom = null;
         _SafeStr_7638 = false;
         _SafeStr_7638 = param1.owner;
         _SafeStr_6544 = param1.guestRoomId;
      }
      
      public function onRoomExit() : void
      {
         if(_SafeStr_7735 != null)
         {
            _SafeStr_7735.dispose();
            _SafeStr_7735 = null;
         }
         if(_enteredGuestRoom != null)
         {
            _enteredGuestRoom.dispose();
            _enteredGuestRoom = null;
         }
         _SafeStr_7638 = false;
      }
      
      public function set enteredRoom(param1:_SafeCls_1994) : void
      {
         if(_enteredGuestRoom != null)
         {
            _enteredGuestRoom.dispose();
         }
         _enteredGuestRoom = param1;
      }
      
      public function set roomEventData(param1:_SafeCls_2000) : void
      {
         if(_SafeStr_7735 != null)
         {
            _SafeStr_7735.dispose();
         }
         _SafeStr_7735 = param1;
      }
      
      public function get popularTagsArrived() : Boolean
      {
         return _lastMsg != null && _lastMsg as _SafeCls_2051 != null;
      }
      
      public function get guestRoomSearchArrived() : Boolean
      {
         return _lastMsg != null && _lastMsg as _SafeCls_2068 != null;
      }
      
      public function get officialRoomsArrived() : Boolean
      {
         return _lastMsg != null && _lastMsg as _SafeCls_1982 != null;
      }
      
      public function get categoriesWithUserCountArrived() : Boolean
      {
         return _lastMsg != null && _lastMsg as _SafeCls_2077 != null;
      }
      
      public function set guestRoomSearchResults(param1:_SafeCls_2068) : void
      {
         disposeCurrentMsg();
         _lastMsg = param1;
         _SafeStr_3081 = param1.ad;
         _SafeStr_7392 = false;
      }
      
      public function set popularTags(param1:_SafeCls_2051) : void
      {
         disposeCurrentMsg();
         _lastMsg = param1;
         _SafeStr_7392 = false;
      }
      
      public function set officialRooms(param1:_SafeCls_1982) : void
      {
         disposeCurrentMsg();
         _lastMsg = param1;
         _SafeStr_7392 = false;
      }
      
      public function set categoriesWithVisitorData(param1:_SafeCls_2077) : void
      {
         disposeCurrentMsg();
         _lastMsg = param1;
         _SafeStr_7392 = false;
      }
      
      private function disposeCurrentMsg() : void
      {
         if(_lastMsg == null)
         {
            return;
         }
         _lastMsg.dispose();
         _lastMsg = null;
      }
      
      public function set adRoom(param1:_SafeCls_1972) : void
      {
         _SafeStr_3081 = param1;
      }
      
      public function set promotedRooms(param1:_SafeCls_2013) : void
      {
         _promotedRooms = param1;
      }
      
      public function get adRoom() : _SafeCls_1972
      {
         return _SafeStr_3081;
      }
      
      public function get guestRoomSearchResults() : _SafeCls_2068
      {
         return _lastMsg as _SafeCls_2068;
      }
      
      public function get popularTags() : _SafeCls_2051
      {
         return _lastMsg as _SafeCls_2051;
      }
      
      public function get officialRooms() : _SafeCls_1982
      {
         return _lastMsg as _SafeCls_1982;
      }
      
      public function get categoriesWithVisitorData() : _SafeCls_2077
      {
         return _lastMsg as _SafeCls_2077;
      }
      
      public function get promotedRooms() : _SafeCls_2013
      {
         return _promotedRooms;
      }
      
      public function get roomEventData() : _SafeCls_2000
      {
         return _SafeStr_7735;
      }
      
      public function get avatarId() : int
      {
         return _SafeStr_3263;
      }
      
      public function get eventMod() : Boolean
      {
         return _SafeStr_10069;
      }
      
      public function get roomPicker() : Boolean
      {
         return _SafeStr_9058;
      }
      
      public function get currentRoomOwner() : Boolean
      {
         return _SafeStr_7638;
      }
      
      public function get enteredGuestRoom() : _SafeCls_1994
      {
         return _enteredGuestRoom;
      }
      
      public function get hcMember() : Boolean
      {
         return _SafeStr_9893;
      }
      
      public function get createdFlatId() : int
      {
         return _SafeStr_9965;
      }
      
      public function get homeRoomId() : int
      {
         return _SafeStr_3596;
      }
      
      public function get hotRoomPopupOpen() : Boolean
      {
         return _hotRoomPopupOpen;
      }
      
      public function get currentRoomRating() : int
      {
         return _SafeStr_9772;
      }
      
      public function get canRate() : Boolean
      {
         return _SafeStr_3788;
      }
      
      public function get settingsReceived() : Boolean
      {
         return _SafeStr_9920;
      }
      
      public function get adIndex() : int
      {
         return _SafeStr_9621;
      }
      
      public function get currentRoomIsStaffPick() : Boolean
      {
         return _SafeStr_9747;
      }
      
      public function get currentRoomId() : int
      {
         return _SafeStr_6544;
      }
      
      public function set avatarId(param1:int) : void
      {
         _SafeStr_3263 = param1;
      }
      
      public function set createdFlatId(param1:int) : void
      {
         _SafeStr_9965 = param1;
      }
      
      public function set hcMember(param1:Boolean) : void
      {
         _SafeStr_9893 = param1;
      }
      
      public function set eventMod(param1:Boolean) : void
      {
         _SafeStr_10069 = param1;
      }
      
      public function set roomPicker(param1:Boolean) : void
      {
         _SafeStr_9058 = param1;
      }
      
      public function set hotRoomPopupOpen(param1:Boolean) : void
      {
         _hotRoomPopupOpen = param1;
      }
      
      public function set homeRoomId(param1:int) : void
      {
         _SafeStr_3596 = param1;
      }
      
      public function set currentRoomRating(param1:int) : void
      {
         _SafeStr_9772 = param1;
      }
      
      public function set canRate(param1:Boolean) : void
      {
         _SafeStr_3788 = param1;
      }
      
      public function set settingsReceived(param1:Boolean) : void
      {
         _SafeStr_9920 = param1;
      }
      
      public function set adIndex(param1:int) : void
      {
         _SafeStr_9621 = param1;
      }
      
      public function set currentRoomIsStaffPick(param1:Boolean) : void
      {
         _SafeStr_9747 = param1;
      }
      
      public function set categories(param1:Array) : void
      {
         _SafeStr_7773 = param1;
         _SafeStr_8456 = [];
         for each(var _loc2_ in _SafeStr_7773)
         {
            if(_loc2_.visible)
            {
               _SafeStr_8456.push(_loc2_);
            }
         }
      }
      
      public function get allCategories() : Array
      {
         return _SafeStr_7773;
      }
      
      public function get visibleCategories() : Array
      {
         return _SafeStr_8456;
      }
      
      public function getCategoryById(param1:int) : _SafeCls_2059
      {
         for each(var _loc2_ in _SafeStr_7773)
         {
            if(_loc2_.nodeId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function set eventCategories(param1:Array) : void
      {
         _SafeStr_8491 = param1;
         _SafeStr_8613 = [];
         for each(var _loc2_ in _SafeStr_8491)
         {
            if(_loc2_.visible)
            {
               _SafeStr_8613.push(_loc2_);
            }
         }
      }
      
      public function get allEventCategories() : Array
      {
         return _SafeStr_8491;
      }
      
      public function get visibleEventCategories() : Array
      {
         return _SafeStr_8613;
      }
      
      public function getEventCategoryById(param1:int) : _SafeCls_1975
      {
         for each(var _loc2_ in _SafeStr_7773)
         {
            if(_loc2_.categoryId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function onFavourites(param1:_SafeCls_1904) : void
      {
         this._SafeStr_10114 = param1.limit;
         this._SafeStr_9018 = param1.favouriteRoomIds.length;
         this._SafeStr_8242 = new Dictionary();
         for each(var _loc2_ in param1.favouriteRoomIds)
         {
            this._SafeStr_8242[_loc2_] = "yes";
         }
      }
      
      public function favouriteChanged(param1:int, param2:Boolean) : void
      {
         _SafeStr_8242[param1] = param2 ? "yes" : null;
         _SafeStr_9018 += param2 ? 1 : -1;
      }
      
      public function isCurrentRoomFavourite() : Boolean
      {
         var _loc1_:int = _enteredGuestRoom.flatId;
         return _SafeStr_8242[_loc1_] != null;
      }
      
      public function isCurrentRoomHome() : Boolean
      {
         if(_enteredGuestRoom == null)
         {
            return false;
         }
         var _loc1_:int = _enteredGuestRoom.flatId;
         return this._SafeStr_3596 == _loc1_;
      }
      
      public function isRoomFavourite(param1:int) : Boolean
      {
         return _SafeStr_8242[param1] != null;
      }
      
      public function isFavouritesFull() : Boolean
      {
         return _SafeStr_9018 >= _SafeStr_10114;
      }
      
      public function isRoomHome(param1:int) : Boolean
      {
         return param1 == _SafeStr_3596;
      }
      
      public function startLoading() : void
      {
         this._SafeStr_7392 = true;
      }
      
      public function isLoading() : Boolean
      {
         return this._SafeStr_7392;
      }
      
      public function get friendList() : _SafeCls_6266
      {
         return _friendList;
      }
      
      public function getAndResetSessionTags() : RoomSessionTags
      {
         var _loc1_:RoomSessionTags = _SafeStr_8797;
         _SafeStr_8797 = null;
         return _loc1_;
      }
      
      public function set roomSessionTags(param1:RoomSessionTags) : void
      {
         _SafeStr_8797 = param1;
      }
      
      public function get competitionRoomsData() : _SafeCls_1984
      {
         return _SafeStr_9860;
      }
      
      public function set competitionRoomsData(param1:_SafeCls_1984) : void
      {
         _SafeStr_9860 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1629 = "_-113"
 * @identifier _SafeCls_1904 = "_-21M"
 * @identifier _SafeCls_1972 = "_-z1G"
 * @identifier _SafeCls_1975 = "_-kG"
 * @identifier _SafeCls_1981 = "_-Y10"
 * @identifier _SafeCls_1982 = "_-g1X"
 * @identifier _SafeCls_1984 = "_-ZO"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_2000 = "_-oj"
 * @identifier _SafeCls_2013 = "_-CZ"
 * @identifier _SafeCls_2051 = "_-Q1y"
 * @identifier _SafeCls_2059 = "_-Dq"
 * @identifier _SafeCls_2068 = "_-lc"
 * @identifier _SafeCls_2077 = "_-o1X"
 * @identifier _SafeCls_6266 = "_-pL"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_1361 = "_-sB"
 * @identifier _SafePkg_1436 = "_-D2E"
 * @identifier _SafeStr_3081 = "_-U1m"
 * @identifier _SafeStr_3263 = "_-82r"
 * @identifier _SafeStr_3596 = "_-z13"
 * @identifier _SafeStr_3788 = "_-W1Y"
 * @identifier _SafeStr_6544 = "_-F7"
 * @identifier _SafeStr_7392 = "_-y1X"
 * @identifier _SafeStr_7638 = "_-mj"
 * @identifier _SafeStr_7735 = "_-31t"
 * @identifier _SafeStr_7773 = "_-hG"
 * @identifier _SafeStr_8242 = "_-y16"
 * @identifier _SafeStr_8456 = "_-yq"
 * @identifier _SafeStr_8491 = "_-E12"
 * @identifier _SafeStr_8613 = "_-m1j"
 * @identifier _SafeStr_8797 = "_-21l"
 * @identifier _SafeStr_9018 = "_-N2v"
 * @identifier _SafeStr_9058 = "_-H2T"
 * @identifier _SafeStr_9621 = "_-d1K"
 * @identifier _SafeStr_9747 = "_-2l"
 * @identifier _SafeStr_9772 = "_-sO"
 * @identifier _SafeStr_9860 = "_-O2k"
 * @identifier _SafeStr_9893 = "_-q16"
 * @identifier _SafeStr_9920 = "_-F2u"
 * @identifier _SafeStr_9965 = "_-L9"
 * @identifier _SafeStr_10069 = "_-fD"
 * @identifier _SafeStr_10114 = "_-E1l"
 */
