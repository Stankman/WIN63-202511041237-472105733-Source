package com.sulake.room.object
{
   import com.sulake.room.object.logic.IRoomObjectEventHandler;
   import com.sulake.room.object.logic.IRoomObjectMouseHandler;
   import com.sulake.room.object.visualization.IRoomObjectVisualization;
   import com.sulake.room.utils.*;
   
   public class RoomObject implements IRoomObjectController
   {
      
      private static var _SafeStr_9462:int = 0;
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2391:String = "";
      
      private var _SafeStr_2800:Vector3d;
      
      private var _SafeStr_2719:Vector3d;
      
      private var _SafeStr_9122:Vector3d;
      
      private var _SafeStr_9341:Vector3d;
      
      private var _SafeStr_7551:Array;
      
      private var _SafeStr_6558:RoomObjectModel;
      
      private var _visualization:IRoomObjectVisualization;
      
      private var _SafeStr_7052:IRoomObjectEventHandler;
      
      private var _SafeStr_6570:int;
      
      private var _avatarLibraryAssetName:String;
      
      private var _SafeStr_9218:int = 0;
      
      private var _SafeStr_4000:Boolean = false;
      
      public function RoomObject(param1:int, param2:int, param3:String)
      {
         var _loc4_:Number = NaN;
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2800 = new Vector3d();
         _SafeStr_2719 = new Vector3d();
         _SafeStr_9122 = new Vector3d();
         _SafeStr_9341 = new Vector3d();
         _SafeStr_7551 = new Array(param2);
         _loc4_ = param2 - 1;
         while(_loc4_ >= 0)
         {
            _SafeStr_7551[_loc4_] = 0;
            _loc4_--;
         }
         _SafeStr_2391 = param3;
         _SafeStr_6558 = new RoomObjectModel();
         _visualization = null;
         _SafeStr_7052 = null;
         _SafeStr_6570 = 0;
         _SafeStr_9218 = _SafeStr_9462++;
      }
      
      public function dispose() : void
      {
         _SafeStr_2800 = null;
         _SafeStr_2719 = null;
         _SafeStr_7551 = null;
         _avatarLibraryAssetName = null;
         setVisualization(null);
         setEventHandler(null);
         if(_SafeStr_6558 != null)
         {
            _SafeStr_6558.dispose();
            _SafeStr_6558 = null;
         }
      }
      
      public function setInitialized(param1:Boolean) : void
      {
         _SafeStr_4000 = param1;
      }
      
      public function isInitialized() : Boolean
      {
         return _SafeStr_4000;
      }
      
      public function getId() : int
      {
         return _SafeStr_2485;
      }
      
      public function getInstanceId() : int
      {
         return _SafeStr_9218;
      }
      
      public function getType() : String
      {
         return _SafeStr_2391;
      }
      
      public function getLocation() : IVector3d
      {
         _SafeStr_9122.assign(_SafeStr_2800);
         return _SafeStr_9122;
      }
      
      public function getDirection() : IVector3d
      {
         _SafeStr_9341.assign(_SafeStr_2719);
         return _SafeStr_9341;
      }
      
      public function getModel() : IRoomObjectModel
      {
         return _SafeStr_6558;
      }
      
      public function getModelController() : IRoomObjectModelController
      {
         return _SafeStr_6558;
      }
      
      public function getState(param1:int) : int
      {
         if(param1 >= 0 && param1 < _SafeStr_7551.length)
         {
            return _SafeStr_7551[param1];
         }
         return -1;
      }
      
      public function getVisualization() : IRoomObjectVisualization
      {
         return _visualization;
      }
      
      public function setLocation(param1:IVector3d) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_2800.x != param1.x || _SafeStr_2800.y != param1.y || _SafeStr_2800.z != param1.z)
         {
            _SafeStr_2800.x = param1.x;
            _SafeStr_2800.y = param1.y;
            _SafeStr_2800.z = param1.z;
            _SafeStr_6570 = _SafeStr_6570 + 1;
         }
      }
      
      public function setDirection(param1:IVector3d) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_2719.x != param1.x || _SafeStr_2719.y != param1.y || _SafeStr_2719.z != param1.z)
         {
            _SafeStr_2719.x = (param1.x % 360 + 360) % 360;
            _SafeStr_2719.y = (param1.y % 360 + 360) % 360;
            _SafeStr_2719.z = (param1.z % 360 + 360) % 360;
            _SafeStr_6570 = _SafeStr_6570 + 1;
         }
      }
      
      public function setState(param1:int, param2:int) : Boolean
      {
         if(param2 >= 0 && param2 < _SafeStr_7551.length)
         {
            if(_SafeStr_7551[param2] != param1)
            {
               _SafeStr_7551[param2] = param1;
               _SafeStr_6570 = _SafeStr_6570 + 1;
            }
            return true;
         }
         return false;
      }
      
      public function setVisualization(param1:IRoomObjectVisualization) : void
      {
         if(param1 != _visualization)
         {
            if(_visualization != null)
            {
               _visualization.dispose();
            }
            _visualization = param1;
            if(_visualization != null)
            {
               _visualization.object = this;
            }
         }
      }
      
      public function setEventHandler(param1:IRoomObjectEventHandler) : void
      {
         if(param1 == _SafeStr_7052)
         {
            return;
         }
         var _loc2_:IRoomObjectEventHandler = _SafeStr_7052;
         if(_loc2_ != null)
         {
            _SafeStr_7052 = null;
            _loc2_.object = null;
         }
         _SafeStr_7052 = param1;
         if(_SafeStr_7052 != null)
         {
            _SafeStr_7052.object = this;
         }
      }
      
      public function getEventHandler() : IRoomObjectEventHandler
      {
         return _SafeStr_7052;
      }
      
      public function getUpdateID() : int
      {
         return _SafeStr_6570;
      }
      
      public function getMouseHandler() : IRoomObjectMouseHandler
      {
         return getEventHandler();
      }
      
      public function getAvatarLibraryAssetName() : String
      {
         if(!_avatarLibraryAssetName)
         {
            _avatarLibraryAssetName = "avatar_" + getId();
         }
         return _avatarLibraryAssetName;
      }
      
      public function tearDown() : void
      {
         if(_SafeStr_7052)
         {
            _SafeStr_7052.tearDown();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2719 = "_-y1P"
 * @identifier _SafeStr_2800 = "_-n1N"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6570 = "_-l1w"
 * @identifier _SafeStr_7052 = "_-N2X"
 * @identifier _SafeStr_7551 = "_-mN"
 * @identifier _SafeStr_9122 = "_-si"
 * @identifier _SafeStr_9218 = "_-C1h"
 * @identifier _SafeStr_9341 = "_-YD"
 * @identifier _SafeStr_9462 = "_-81Z"
 */
