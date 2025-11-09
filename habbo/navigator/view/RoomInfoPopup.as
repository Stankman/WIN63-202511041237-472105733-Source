package com.sulake.habbo.navigator.view
{
   import _SafePkg_162._SafeCls_1466;
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_156._SafeCls_1195;
   import _SafePkg_156._SafeCls_1275;
   import _SafePkg_156._SafeCls_963;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import com.sulake.habbo.navigator.roomsettings.RoomSettingsCtrl;
   import com.sulake.habbo.navigator.transitional.LegacyNavigator;
   import com.sulake.habbo.session.enum.RoomTradingLevelEnum;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomInfoPopup
   {
      
      private var _window:_SafeCls_5986;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_8530:Vector.<String> = new Vector.<String>(0);
      
      private var _SafeStr_2328:_SafeCls_1994 = null;
      
      private var _SafeStr_8697:Point = new Point(-1,-1);
      
      private var _SafeStr_8801:Boolean = false;
      
      private var _SafeStr_9585:Boolean;
      
      private var _SafeStr_8822:Boolean = false;
      
      private var _SafeStr_9882:Boolean;
      
      public function RoomInfoPopup(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function show(param1:Boolean) : void
      {
         if(param1)
         {
            if(!_window)
            {
               createWindow();
            }
            populate();
            _window.visible = true;
            _SafeStr_8801 = false;
            _SafeStr_8822 = false;
         }
         else if(_window)
         {
            _window.visible = false;
         }
      }
      
      public function get visible() : Boolean
      {
         if(!_window)
         {
            return false;
         }
         return _window.visible;
      }
      
      public function showAt(param1:Boolean, param2:int, param3:int) : void
      {
         var _loc4_:* = !this.visible;
         show(param1);
         if(param1)
         {
            var _loc5_:Point = new Point(param2,param3 - _window.height / 2);
            if(_SafeStr_8697 != null)
            {
               if(_loc4_ && param1 && _SafeStr_2328)
               {
                  _navigator.trackEventLog("browse.openroominfo","Results",_SafeStr_2328.roomName,_SafeStr_2328.flatId);
               }
            }
            position = null;
            _window.activate();
         }
      }
      
      public function setData(param1:_SafeCls_1994) : void
      {
         this._SafeStr_2328 = param1;
      }
      
      public function getGlobalRectangle(param1:Rectangle) : void
      {
         _window.getGlobalRectangle(param1);
      }
      
      private function set position(param1:Point) : void
      {
         _window.position = param1;
         _SafeStr_8697 = param1;
      }
      
      private function get roomIsHome() : Boolean
      {
         if(_SafeStr_8801)
         {
            return _SafeStr_9585;
         }
         return _navigator.legacyNavigator.isRoomHome(_SafeStr_2328.flatId);
      }
      
      private function set roomIsHome(param1:Boolean) : void
      {
         _SafeStr_8801 = true;
         _SafeStr_9585 = param1;
      }
      
      private function get roomIsFavorite() : Boolean
      {
         if(_SafeStr_8822)
         {
            return _SafeStr_9882;
         }
         return _navigator.legacyNavigator.isRoomFavorite(_SafeStr_2328.flatId);
      }
      
      private function set roomIsFavorite(param1:Boolean) : void
      {
         _SafeStr_8822 = true;
         _SafeStr_9882 = param1;
      }
      
      private function populate() : void
      {
         var _loc7_:_SafeCls_1466 = null;
         var _loc5_:String = null;
         var _loc1_:String = null;
         if(_SafeStr_2328 == null)
         {
            return;
         }
         var _loc4_:IItemListWindow = IItemListWindow(_window.findChildByName("main_content"));
         var _loc9_:IItemListWindow = IItemListWindow(_window.findChildByName("header_content"));
         var _loc6_:IItemListWindow = IItemListWindow(_window.findChildByName("bottom_itemlist"));
         _window.findChildByName("room_owner_region").visible = _SafeStr_2328.showOwner;
         _window.findChildByName("room_group_region").visible = _SafeStr_2328.groupBadgeCode != "";
         _window.findChildByName("room_name").caption = _SafeStr_2328.roomName;
         _window.findChildByName("room_desc").caption = _SafeStr_2328.description;
         _window.findChildByName("owner_name").caption = _SafeStr_2328.ownerName;
         _window.findChildByName("room_owner_region").id = _SafeStr_2328.ownerId;
         _window.findChildByName("room_owner_region").procedure = ownerLinkProcedure;
         _window.findChildByName("favorite_region").procedure = roomFavoriteRegionProcedure;
         _window.findChildByName("home_region").procedure = homeRoomRegionProcedure;
         _window.findChildByName("settings_region").procedure = settingsRegionProcedure;
         _window.findChildByName("settings_container").visible = _SafeStr_2328.ownerName == _navigator.sessionData.userName;
         if(_navigator.context.configuration.getBoolean("room.report.enabled") && _SafeStr_2328.ownerName != _navigator.sessionData.userName)
         {
            _window.findChildByName("report_region").id = _SafeStr_2328.ownerId;
            _window.findChildByName("report_region").procedure = reportRegionProcedure;
            _window.findChildByName("report_region").visible = true;
            _window.findChildByName("report_container").visible = true;
         }
         else
         {
            _window.findChildByName("report_region").visible = false;
            _window.findChildByName("report_container").visible = false;
         }
         IItemListWindow(_window.findChildByName("midBottom_itemlist")).arrangeListItems();
         IStaticBitmapWrapperWindow(_window.findChildByName("favorite_icon")).assetUri = "newnavigator_icon_fav_" + (roomIsFavorite ? "yes" : "no");
         IStaticBitmapWrapperWindow(_window.findChildByName("home_icon")).assetUri = "newnavigator_icon_home_" + (roomIsHome ? "yes" : "no");
         var _loc8_:* = _SafeStr_2328.groupBadgeCode != "";
         _window.findChildByName("room_group_badge").visible = _loc8_;
         _window.findChildByName("room_owner_region").visible = _SafeStr_2328.showOwner;
         _window.findChildByName("room_group_region").visible = _loc8_;
         _window.findChildByName("room_group_owner_container").visible = _loc8_ || _SafeStr_2328.showOwner;
         if(_loc8_)
         {
            _SafeCls_6241(_SafeCls_6062(_window.findChildByName("room_group_badge")).widget).badgeId = _SafeStr_2328.groupBadgeCode;
            _window.findChildByName("group_name").caption = _SafeStr_2328.groupName;
            _window.findChildByName("group_name").id = _SafeStr_2328.habboGroupId;
            _window.findChildByName("room_group_region").id = _SafeStr_2328.habboGroupId;
            _window.findChildByName("room_group_region").procedure = groupLinkProcedure;
            _loc7_ = _navigator.getCachedGroupDetails(_SafeStr_2328.habboGroupId);
            if(_loc7_)
            {
               if(_loc7_.isOwner)
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_admin")).assetUri = "newnavigator_icon_group_owner";
               }
               else if(_loc7_.isAdmin)
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_admin")).assetUri = "newnavigator_icon_group_admin";
               }
               else
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_admin")).assetUri = null;
               }
               IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_size")).assetUri = "${image.library.url}guilds/grouptype_icon_" + _loc7_.type + ".png";
               IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_furnish")).assetUri = !_loc7_.membersCanDecorate ? null : "${image.library.url}guilds/group_decorate_icon.png";
            }
         }
         else
         {
            IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_admin")).assetUri = null;
            IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_size")).assetUri = null;
            IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_furnish")).assetUri = null;
         }
         var _loc3_:* = _SafeStr_2328.roomAdExpiresInMin > 0;
         if(_loc3_)
         {
            _loc5_ = _navigator.localization.getLocalizationWithParams("navigator.eventsettings.name") + ": " + _SafeStr_2328.roomAdName;
            _loc1_ = _navigator.localization.getLocalizationWithParams("navigator.eventsettings.desc") + ": " + _SafeStr_2328.roomAdDescription + "\n";
            _loc1_ += _navigator.localization.getLocalizationWithParams("roomad.event.expiration_time") + FriendlyTime.getFriendlyTime(_navigator.localization,_SafeStr_2328.roomAdExpiresInMin * 60);
            _window.findChildByName("event_name").caption = _loc5_;
            _window.findChildByName("event_desc").caption = _loc1_;
         }
         _loc6_.getListItemByName("event_info").visible = _loc3_;
         _loc9_.arrangeListItems();
         _SafeStr_8530 = new Vector.<String>(0);
         var _loc2_:IItemListWindow = IItemListWindow(_window.findChildByName("tag_list"));
         _loc2_.destroyListItems();
         var _loc10_:int = 0;
         while(0 < _SafeStr_2328.tags.length)
         {
            _SafeStr_8530.push(_SafeStr_2328.tags[0]);
            _loc2_.addListItem(getNewTagItem(_SafeStr_2328.tags[0],0));
            _loc10_++;
         }
         clearProperties();
         addProperty("properties","${navigator.roompopup.property.trading}",RoomTradingLevelEnum.getLocalizationKey(_SafeStr_2328.tradeMode));
         if(_navigator.context.configuration.getBoolean("room.ranking.enabled"))
         {
            addProperty("properties","${navigator.roompopup.property.ranking}",_SafeStr_2328.ranking.toString());
         }
         addProperty("properties","${navigator.roompopup.property.max_users}",_SafeStr_2328.maxUserCount.toString());
         IStaticBitmapWrapperWindow(_window.findChildByName("room_thumbnail")).assetUri = "newnavigator_default_room";
         if(_navigator.sessionData.isPerkAllowed("NAVIGATOR_ROOM_THUMBNAIL_CAMERA"))
         {
            if(_SafeStr_2328.officialRoomPicRef != null)
            {
               if(_navigator.getBoolean("new.navigator.official.room.thumbnails.in.amazon"))
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("room_thumbnail")).assetUri = _navigator.getProperty("navigator.thumbnail.url_base") + _SafeStr_2328.flatId + ".png";
               }
               else
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("room_thumbnail")).assetUri = _navigator.getProperty("image.library.url") + _SafeStr_2328.officialRoomPicRef;
               }
            }
            else
            {
               IStaticBitmapWrapperWindow(_window.findChildByName("room_thumbnail")).assetUri = _navigator.getProperty("navigator.thumbnail.url_base") + _SafeStr_2328.flatId + ".png";
            }
         }
         _loc6_.arrangeListItems();
         _loc4_.arrangeListItems();
      }
      
      private function clearProperties() : void
      {
         IItemListWindow(_window.findChildByName("properties")).destroyListItems();
      }
      
      private function addProperty(param1:String, param2:String, param3:String) : void
      {
         var _loc5_:IItemListWindow = IItemListWindow(_window.findChildByName(param1));
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(_navigator.windowManager.buildFromXML(XML(_navigator.assets.getAssetByName("property_xml").content)));
         _loc4_.findChildByName("property_name").caption = param2;
         _loc4_.findChildByName("property_value").caption = param3;
         _loc5_.addListItem(_loc4_);
      }
      
      private function getNewTagItem(param1:String, param2:int) : _SafeCls_5959
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_navigator.windowManager.buildFromXML(XML(_navigator.assets.getAssetByName("tag_xml").content)));
         var _loc4_:IRegionWindow = IRegionWindow(_loc3_.findChildByName("tag_region"));
         _loc4_.id = param2;
         _loc4_.procedure = tagRegionProcedure;
         _loc4_.findChildByName("tag_text").caption = "#" + param1;
         return _loc4_;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_5986(_navigator.windowManager.buildFromXML(XML(_navigator.assets.getAssetByName("room_info_popup_bubble_xml").content)));
      }
      
      private function ownerLinkProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.getExtendedProfile(param2.id);
            destroy();
         }
      }
      
      private function groupLinkProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.getGuildInfo(param2.id);
            destroy();
         }
      }
      
      private function reportRegionProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.habboHelp.reportRoom(_SafeStr_2328.flatId,_SafeStr_2328.roomName,_SafeStr_2328.description);
            destroy();
         }
      }
      
      private function tagRegionProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.performTagSearch(_SafeStr_8530[param2.id]);
            destroy();
         }
      }
      
      private function settingsRegionProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:RoomSettingsCtrl = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl;
            _loc3_.startRoomSettingsEditFromNavigator(_SafeStr_2328.flatId,_SafeStr_2328.habboGroupId);
            destroy();
         }
      }
      
      private function roomFavoriteRegionProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(!roomIsFavorite)
            {
               _navigator.communication.connection.send(new _SafeCls_963(_SafeStr_2328.flatId));
               roomIsFavorite = true;
            }
            else
            {
               _navigator.communication.connection.send(new _SafeCls_1275(_SafeStr_2328.flatId));
               roomIsFavorite = false;
            }
            IStaticBitmapWrapperWindow(_window.findChildByName("favorite_icon")).assetUri = "newnavigator_icon_fav_" + (roomIsFavorite ? "yes" : "no");
         }
      }
      
      private function homeRoomRegionProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(!roomIsHome)
            {
               _navigator.communication.connection.send(new _SafeCls_1195(_SafeStr_2328.flatId));
               roomIsHome = true;
            }
            IStaticBitmapWrapperWindow(_window.findChildByName("home_icon")).assetUri = "newnavigator_icon_home_" + (roomIsHome ? "yes" : "no");
         }
      }
      
      private function destroy() : void
      {
         if(_window)
         {
            _window.destroy();
         }
         _window = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_963 = "_-d6"
 * @identifier _SafeCls_1195 = "_-EN"
 * @identifier _SafeCls_1275 = "_-Ff"
 * @identifier _SafeCls_1466 = "_-z1X"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2328 = "_-go"
 * @identifier _SafeStr_8530 = "_-bk"
 * @identifier _SafeStr_8697 = "_-uP"
 * @identifier _SafeStr_8801 = "_-X1"
 * @identifier _SafeStr_8822 = "_-Xu"
 * @identifier _SafeStr_9585 = "_-l"
 * @identifier _SafeStr_9882 = "_-61J"
 */
