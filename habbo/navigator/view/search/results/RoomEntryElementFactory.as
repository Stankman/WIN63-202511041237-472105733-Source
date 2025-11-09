package com.sulake.habbo.navigator.view.search.results
{
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_156._SafeCls_1275;
   import _SafePkg_156._SafeCls_963;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import com.sulake.habbo.navigator.view.search.ViewMode;
   import com.sulake.habbo.window.utils._SafeCls_6463;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import flash.geom.Rectangle;
   
   public class RoomEntryElementFactory
   {
      
      public static const TILES_PER_CONTAINER:int = 3;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_9321:_SafeCls_5986;
      
      private var _SafeStr_9531:_SafeCls_5986;
      
      private var _SafeStr_9912:IItemListWindow;
      
      private var _SafeStr_2798:int;
      
      public function RoomEntryElementFactory(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_2798 = ViewMode.getViewMode("hotel_view");
      }
      
      public function set viewMode(param1:int) : void
      {
         _SafeStr_2798 = param1;
      }
      
      public function set rowEntryTemplate(param1:_SafeCls_5986) : void
      {
         _SafeStr_9321 = param1;
      }
      
      public function set tileEntryTemplate(param1:_SafeCls_5986) : void
      {
         _SafeStr_9531 = param1;
      }
      
      public function set tileContainerTemplate(param1:IItemListWindow) : void
      {
         _SafeStr_9912 = param1;
      }
      
      public function get rowEntryTemplateHeight() : int
      {
         return _SafeStr_9321.height;
      }
      
      public function getNewRowElement(param1:_SafeCls_1994, param2:int, param3:int = -1) : _SafeCls_5986
      {
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_9321.clone());
         if(param3 != -1)
         {
            _loc4_.width = param3;
         }
         _SafeCls_6057(_loc4_).color = RoomEntryUtils.getModulatedBackgroundColor(param2,_SafeCls_6057(_loc4_).color);
         updateCommonEntryElements(_loc4_,param1,false);
         _loc4_.findChildByName("grouphome_icon").visible = param1.groupBadgeCode != "";
         return _loc4_;
      }
      
      public function getNewTileElement(param1:_SafeCls_1994, param2:int) : _SafeCls_5986
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_9531.clone());
         updateCommonEntryElements(_loc3_,param1,true);
         if(param1.groupBadgeCode != "")
         {
            _loc3_.findChildByName("room_group_badge").visible = true;
            _SafeCls_6241(_SafeCls_6062(_loc3_.findChildByName("room_group_badge")).widget).badgeId = param1.groupBadgeCode;
         }
         if(param1.officialRoomPicRef != null)
         {
            if(_navigator.getBoolean("new.navigator.official.room.thumbnails.in.amazon"))
            {
               IStaticBitmapWrapperWindow(_loc3_.findChildByName("room_pic_placeholder")).assetUri = _navigator.getProperty("navigator.thumbnail.url_base") + param1.officialRoomPicRef;
            }
            else
            {
               IStaticBitmapWrapperWindow(_loc3_.findChildByName("room_pic_placeholder")).assetUri = _navigator.getProperty("image.library.url") + param1.officialRoomPicRef;
            }
         }
         else
         {
            IStaticBitmapWrapperWindow(_loc3_.findChildByName("room_pic_placeholder")).assetUri = _navigator.getProperty("navigator.thumbnail.url_base") + param1.flatId + ".png";
         }
         return _loc3_;
      }
      
      private function updateCommonEntryElements(param1:_SafeCls_5986, param2:_SafeCls_1994, param3:Boolean) : void
      {
         param1.findChildByName("room_usercount").caption = param2.userCount.toString();
         param1.findChildByName("room_name").caption = ViewMode.isEventViewMode(_SafeStr_2798) ? param2.roomAdName : param2.roomName;
         param1.findChildByName("go_to_room_region").id = param2.flatId;
         param1.findChildByName("go_to_room_region").addEventListener("WME_CLICK",onGoButtonClicked);
         param1.findChildByName("go_to_room_region").addEventListener("WME_OVER",param3 ? onTileGoToRoomMouseOver : onGoToRoomMouseOver);
         param1.findChildByName("info_popup_click_region").id = param2.flatId;
         param1.findChildByName("info_popup_click_region").addEventListener("WME_CLICK",onMouseClicked);
         param1.findChildByName("info_popup_click_region").addEventListener("WME_OVER",onRoomRoomInfoMouseOver);
         _SafeCls_6057(param1.findChildByName("room_info_usercount_border")).color = _SafeCls_6463.getUserCountColor(param2.userCount,param2.maxUserCount);
         IStaticBitmapWrapperWindow(param1.findChildByName("doormode_icon")).assetUri = RoomEntryUtils.getDoorModeIconAsset(param2.doorMode);
      }
      
      public function getNewTileContainerElement() : IItemListWindow
      {
         return _SafeStr_9912.clone() as IItemListWindow;
      }
      
      private function onGoButtonClicked(param1:_SafeCls_5966) : void
      {
         _navigator.goToRoom(param1.window.id);
      }
      
      private function onMouseClicked(param1:_SafeCls_5966) : void
      {
         var _loc2_:Rectangle = new Rectangle();
         param1.window.getGlobalRectangle(_loc2_);
         _navigator.view.showRoomInfoBubbleAt(_navigator.currentResults.findGuestRoom(param1.window.id),_loc2_.right,(_loc2_.bottom - _loc2_.top) / 2 + _loc2_.top);
      }
      
      private function onRoomRoomInfoMouseOver(param1:_SafeCls_5966) : void
      {
         var _loc2_:Rectangle = null;
         if(_navigator.view.isRoomInfoBubbleVisible)
         {
            _loc2_ = new Rectangle();
            param1.window.getGlobalRectangle(_loc2_);
            _navigator.view.showRoomInfoBubbleAt(_navigator.currentResults.findGuestRoom(param1.window.id),_loc2_.right,(_loc2_.bottom - _loc2_.top) / 2 + _loc2_.top,true);
         }
      }
      
      private function onTileGoToRoomMouseOver(param1:_SafeCls_5966) : void
      {
         var _loc2_:Rectangle = null;
         if(_navigator.view.isRoomInfoBubbleVisible)
         {
            _loc2_ = new Rectangle();
            param1.window.getGlobalRectangle(_loc2_);
            _navigator.view.showRoomInfoBubbleAt(_navigator.currentResults.findGuestRoom(param1.window.id),_loc2_.right - 6,(_loc2_.bottom - _loc2_.top) / 2 + _loc2_.top + 56,true);
         }
      }
      
      private function onGoToRoomMouseOver(param1:_SafeCls_5966) : void
      {
         var _loc2_:Rectangle = null;
         if(_navigator.view.isRoomInfoBubbleVisible)
         {
            _loc2_ = new Rectangle();
            param1.window.getGlobalRectangle(_loc2_);
            _navigator.view.showRoomInfoBubbleAt(_navigator.currentResults.findGuestRoom(param1.window.id),_loc2_.right + 20,(_loc2_.bottom - _loc2_.top) / 2 + _loc2_.top,true);
         }
      }
      
      private function onOwnerLinkClicked(param1:_SafeCls_5966) : void
      {
         _navigator.getExtendedProfile(param1.window.id);
      }
      
      private function onGroupLinkClicked(param1:_SafeCls_5966) : void
      {
         _navigator.getGuildInfo(param1.window.id);
      }
      
      private function onFavoriteRegionClicked(param1:_SafeCls_5966) : void
      {
         var _loc2_:Boolean = _navigator.legacyNavigator.isRoomFavorite(param1.window.id);
         if(_loc2_)
         {
            _navigator.communication.connection.send(new _SafeCls_1275(param1.window.id));
         }
         else
         {
            _navigator.communication.connection.send(new _SafeCls_963(param1.window.id));
         }
         IStaticBitmapWrapperWindow(IRegionWindow(param1.window).findChildByName("favourite_icon")).assetUri = RoomEntryUtils.getFavoriteIcon(!_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_963 = "_-d6"
 * @identifier _SafeCls_1275 = "_-Ff"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeCls_6463 = "_-81J"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2798 = "_-3A"
 * @identifier _SafeStr_9321 = "_-T1"
 * @identifier _SafeStr_9531 = "_-225"
 * @identifier _SafeStr_9912 = "_-92q"
 */
