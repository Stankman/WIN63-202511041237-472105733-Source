package com.sulake.habbo.room
{
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.game._SafeCls_4299;
   import com.sulake.habbo.room.utils._SafeCls_6137;
   import com.sulake.habbo.room.utils._SafeCls_6040;
   import com.sulake.habbo.room.utils._SafeCls_5990;
   import com.sulake.habbo.room.utils._SafeCls_6033;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.IRoomInstance;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.renderer.IRoomRenderingCanvas;
   import flash.events.IEventDispatcher;
   
   [SecureSWF(rename="true")]
   public interface _SafeCls_4289 extends _SafeCls_4287
   {
      
      function getRoom(param1:int) : IRoomInstance;
      
      function getRoomObjectCategory(param1:String) : int;
      
      function getRoomObject(param1:int, param2:int, param3:int) : IRoomObject;
      
      function getRoomObjectWithIndex(param1:int, param2:int, param3:int) : IRoomObject;
      
      function getRoomObjectCount(param1:int, param2:int) : int;
      
      function updateObjectRoomWindow(param1:int, param2:int, param3:Boolean = true) : void;
      
      function setObjectMoverIconSprite(param1:int, param2:int, param3:Boolean, param4:String = null, param5:IStuffData = null, param6:int = -1, param7:int = -1, param8:String = null) : void;
      
      function setObjectMoverIconSpriteVisible(param1:Boolean) : void;
      
      function removeObjectMoverIconSprite() : void;
      
      function getSelectedObjectData(param1:int) : ISelectedRoomObjectData;
      
      function setSelectedObjectData(param1:int, param2:_SafeCls_6033) : void;
      
      function setPlacedObjectData(param1:int, param2:_SafeCls_6033) : void;
      
      function getPlacedObjectData(param1:int) : ISelectedRoomObjectData;
      
      function get connection() : IConnection;
      
      function get events() : IEventDispatcher;
      
      function get gameEngine() : _SafeCls_4299;
      
      function getLegacyGeometry(param1:int) : _SafeCls_5990;
      
      function getFurniStackingHeightMap(param1:int) : _SafeCls_6040;
      
      function getTileObjectMap(param1:int) : _SafeCls_6137;
      
      function getSelectionArrow(param1:int) : IRoomObjectController;
      
      function getTileCursor(param1:int) : IRoomObjectController;
      
      function getIsPlayingGame(param1:int) : Boolean;
      
      function getActiveRoomIsPlayingGame() : Boolean;
      
      function get activeRoomHasHanditemControlBlocked() : Boolean;
      
      function requestRoomAdImage(param1:int, param2:int, param3:int, param4:String, param5:String) : void;
      
      function requestMouseCursor(param1:String, param2:int, param3:String) : void;
      
      function addFloorHole(param1:int, param2:int) : void;
      
      function removeFloorHole(param1:int, param2:int) : void;
      
      function getActiveRoomActiveCanvas() : IRoomRenderingCanvas;
      
      function requestBadgeImageAsset(param1:int, param2:int, param3:int, param4:String, param5:Boolean = true) : void;
      
      function get isDecorateMode() : Boolean;
      
      function get isGameMode() : Boolean;
      
      function get playerUnderCursor() : int;
      
      function get configuration() : _SafeCls_53;
      
      function get roomSessionManager() : IRoomSessionManager;
      
      function get sessionDataManager() : ISessionDataManager;
      
      function get toolbar() : IHabboToolbar;
      
      function get catalog() : IHabboCatalog;
      
      function get roomEvents() : IHabboUserDefinedRoomEvents;
      
      function get windowManager() : _SafeCls_4295;
      
      function isAreaSelectionMode() : Boolean;
      
      function get areaSelectionManager() : IRoomAreaSelectionManager;
      
      function isMoveBlocked() : Boolean;
      
      function isWhereYouClickWhereYouGo() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_4287 = "_-C1L"
 * @identifier _SafeCls_4289 = "_-HS"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4299 = "_-k1A"
 * @identifier _SafeCls_5990 = "_-sy"
 * @identifier _SafeCls_6033 = "_-xR"
 * @identifier _SafeCls_6040 = "_-G12"
 * @identifier _SafeCls_6137 = "_-D2s"
 */
