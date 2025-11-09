package com.sulake.habbo.ui
{
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_4384;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.game._SafeCls_4299;
   import com.sulake.habbo.groups._SafeCls_4383;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.messenger._SafeCls_4300;
   import com.sulake.habbo.moderation.IHabboModeration;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.quest._SafeCls_4726;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.object.IRoomObject;
   import flash.events.IEventDispatcher;
   import flash.geom.Rectangle;
   
   public interface IRoomWidgetHandlerContainer
   {
      
      function get habboTracking() : _SafeCls_4304;
      
      function get roomSession() : IRoomSession;
      
      function get sessionDataManager() : ISessionDataManager;
      
      function get events() : IEventDispatcher;
      
      function get roomEngine() : IRoomEngine;
      
      function get friendList() : _SafeCls_4501;
      
      function get avatarRenderManager() : _SafeCls_4301;
      
      function get inventory() : _SafeCls_4308;
      
      function get toolbar() : IHabboToolbar;
      
      function get navigator() : _SafeCls_4296;
      
      function get habboGroupsManager() : _SafeCls_4383;
      
      function get roomWidgetFactory() : IRoomWidgetFactory;
      
      function get roomSessionManager() : IRoomSessionManager;
      
      function get avatarEditor() : _SafeCls_4384;
      
      function get catalog() : IHabboCatalog;
      
      function get localization() : _SafeCls_52;
      
      function get habboHelp() : IHabboHelp;
      
      function get config() : _SafeCls_53;
      
      function get soundManager() : _SafeCls_4770;
      
      function get messenger() : _SafeCls_4300;
      
      function get moderation() : IHabboModeration;
      
      function get windowManager() : _SafeCls_4295;
      
      function get userDefinedRoomEvents() : IHabboUserDefinedRoomEvents;
      
      function get connection() : IConnection;
      
      function get gameManager() : _SafeCls_4299;
      
      function get questEngine() : _SafeCls_4726;
      
      function get freeFlowChat() : _SafeCls_4303;
      
      function get layoutManager() : _SafeCls_6235;
      
      function setRoomViewColor(param1:uint, param2:int) : void;
      
      function getFirstCanvasId() : int;
      
      function getRoomViewRect() : Rectangle;
      
      function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent;
      
      function addUpdateListener(param1:IRoomWidgetHandler) : void;
      
      function removeUpdateListener(param1:IRoomWidgetHandler) : void;
      
      function isOwnerOfFurniture(param1:IRoomObject) : Boolean;
      
      function getFurnitureOwnerId(param1:IRoomObject) : int;
      
      function isOwnerOfPet(param1:_SafeCls_6113) : Boolean;
      
      function setRoomBackgroundColor(param1:int, param2:int, param3:int) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4299 = "_-k1A"
 * @identifier _SafeCls_4300 = "_-d1Z"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4383 = "_-929"
 * @identifier _SafeCls_4384 = "_-z1L"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4726 = "_-sv"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6235 = "_-u1P"
 */
