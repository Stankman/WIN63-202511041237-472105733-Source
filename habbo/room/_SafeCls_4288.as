package com.sulake.habbo.room
{
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.habbo.room.utils._SafeCls_6137;
   import com.sulake.habbo.room.utils._SafeCls_6040;
   import com.sulake.habbo.room.utils._SafeCls_5990;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.IRoomInstance;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.RoomGeometry;
   
   [SecureSWF(rename="true")]
   public interface _SafeCls_4288 extends _SafeCls_4287
   {
      
      function initializeRoom(param1:int, param2:XML, param3:IVector3d = null, param4:Vector.<IAreaHideInfo> = null) : void;
      
      function getRoom(param1:int) : IRoomInstance;
      
      function disposeRoom(param1:int) : void;
      
      function setOwnUserId(param1:int, param2:int) : void;
      
      function setWorldType(param1:int, param2:String) : void;
      
      function getObjectRoom(param1:int) : IRoomObjectController;
      
      function setFurniStackingHeightMap(param1:int, param2:_SafeCls_6040) : void;
      
      function getFurniStackingHeightMap(param1:int) : _SafeCls_6040;
      
      function getLegacyGeometry(param1:int) : _SafeCls_5990;
      
      function getRoomGeometry(param1:int) : RoomGeometry;
      
      function getTileObjectMap(param1:int) : _SafeCls_6137;
      
      function getRoomNumberValue(param1:int, param2:String) : Number;
      
      function getRoomStringValue(param1:int, param2:String) : String;
      
      function setIsPlayingGame(param1:int, param2:Boolean) : void;
      
      function leaveSpectate() : void;
      
      function setHanditemControlBlocked(param1:int, param2:Boolean) : void;
      
      function refreshTileObjectMap(param1:int, param2:String) : void;
      
      function get configuration() : _SafeCls_53;
      
      function get roomSessionManager() : IRoomSessionManager;
      
      function get sessionDataManager() : ISessionDataManager;
      
      function get windowManager() : _SafeCls_4295;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_4287 = "_-C1L"
 * @identifier _SafeCls_4288 = "_-12f"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5990 = "_-sy"
 * @identifier _SafeCls_6040 = "_-G12"
 * @identifier _SafeCls_6137 = "_-D2s"
 */
