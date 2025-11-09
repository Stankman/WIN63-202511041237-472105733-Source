package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_174._SafeCls_2118;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.domain.RoomSessionTags;
   
   public class PromotedRoomsGuestRoomListCtrl extends GuestRoomListCtrl
   {
      
      private var _SafeStr_2537:_SafeCls_2118;
      
      public function PromotedRoomsGuestRoomListCtrl(param1:HabboNavigator)
      {
         super(param1,-6,false);
      }
      
      public function set category(param1:_SafeCls_2118) : void
      {
         _SafeStr_2537 = param1;
      }
      
      override public function getRooms() : Array
      {
         return _SafeStr_2537.rooms;
      }
      
      override public function beforeEnterRoom(param1:int) : void
      {
         navigator.data.roomSessionTags = new RoomSessionTags(_SafeStr_2537.code,"" + (param1 + 2));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2118 = "_-o1n"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2537 = "_-mx"
 */
