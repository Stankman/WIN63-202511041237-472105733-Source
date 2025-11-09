package com.sulake.habbo.room.preview
{
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.room.object.RoomPlaneParser;
   import com.sulake.habbo.room.object.data._SafeCls_2044;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModelController;
   import com.sulake.room.object.visualization.IRoomObjectVisualization;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.RoomId;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class RoomPreviewer
   {
      
      private static const PREVIEW_CANVAS_ID:int = 1;
      
      private static const PREVIEW_OBJECT_ID:int = 1;
      
      private static const PREVIEW_OBJECT_LOCATION_X:int = 2;
      
      private static const PREVIEW_OBJECT_LOCATION_Y:int = 2;
      
      private static const ALLOWED_IMAGE_CUT:Number = 0.25;
      
      public static const SCALE_NORMAL:int = 64;
      
      public static const SCALE_SMALL:int = 32;
      
      private static const AUTOMATIC_STATE_CHANGE_INTERVAL:int = 2500;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_6583:int = 1;
      
      private var _SafeStr_7996:int = 0;
      
      private var _SafeStr_6843:int = 0;
      
      private var _SafeStr_8138:String = "";
      
      private var _currentPreviewRectangle:Rectangle = null;
      
      private var _currentPreviewCanvasWidth:int = 0;
      
      private var _SafeStr_7616:int = 0;
      
      private var _SafeStr_6933:int = 64;
      
      private var _SafeStr_7832:Boolean;
      
      private var _SafeStr_7647:Boolean;
      
      private var _previousAutomaticStateChangeTime:int;
      
      private var _addViewOffset:Point = new Point(0,0);
      
      private var _disableUpdate:Boolean = false;
      
      public function RoomPreviewer(param1:IRoomEngine, param2:int = 1)
      {
         super();
         _roomEngine = param1;
         _SafeStr_6583 = RoomId.makeRoomPreviewerId(param2);
         if(_roomEngine)
         {
            _roomEngine.events.addEventListener("REOE_ADDED",onRoomObjectAdded);
            _roomEngine.events.addEventListener("REOE_CONTENT_UPDATED",onRoomObjectAdded);
            _roomEngine.events.addEventListener("REE_INITIALIZED",onRoomInitialized);
         }
      }
      
      public function dispose() : void
      {
         reset(true);
         if(_roomEngine && _roomEngine.events != null)
         {
            _roomEngine.events.removeEventListener("REOE_ADDED",onRoomObjectAdded);
            _roomEngine.events.removeEventListener("REOE_CONTENT_UPDATED",onRoomObjectAdded);
            _roomEngine.events.removeEventListener("REE_INITIALIZED",onRoomInitialized);
         }
      }
      
      public function createRoomForPreviews() : void
      {
         var _loc1_:int = 0;
         var _loc2_:RoomPlaneParser = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(_roomEngine)
         {
            _loc1_ = 7;
            _loc2_ = new RoomPlaneParser();
            _loc2_.initializeTileMap(_loc1_ + 2,_loc1_ + 2);
            _loc4_ = 1;
            while(_loc4_ < 1 + _loc1_)
            {
               _loc3_ = 1;
               while(_loc3_ < 1 + _loc1_)
               {
                  _loc2_.setTileHeight(_loc3_,_loc4_,0);
                  _loc3_++;
               }
               _loc4_++;
            }
            _loc2_.initializeFromTileData();
            _roomEngine.initializeRoom(_SafeStr_6583,_loc2_.getXML());
            _loc2_.dispose();
         }
      }
      
      public function reset(param1:Boolean) : void
      {
         if(_roomEngine)
         {
            _roomEngine.disposeObjectFurniture(_SafeStr_6583,1);
            _roomEngine.disposeObjectWallItem(_SafeStr_6583,1);
            _roomEngine.disposeObjectUser(_SafeStr_6583,1);
            if(!param1)
            {
               updatePreviewRoomView();
            }
         }
         _SafeStr_6843 = -2;
      }
      
      public function addFurnitureIntoRoom(param1:int, param2:IVector3d, param3:IStuffData = null, param4:String = null) : int
      {
         if(param3 == null)
         {
            param3 = new _SafeCls_2044();
         }
         if(isRoomEngineReady)
         {
            if(_SafeStr_6843 == 10 && _SafeStr_7996 == param1)
            {
               return 1;
            }
            reset(false);
            _SafeStr_7996 = param1;
            _SafeStr_6843 = 10;
            _SafeStr_8138 = "";
            if(_roomEngine.addObjectFurniture(_SafeStr_6583,1,param1,new Vector3d(2,2,0),param2,0,param3,NaN,-1,0,0,"",true,false))
            {
               _previousAutomaticStateChangeTime = getTimer();
               _SafeStr_7647 = true;
               var _loc5_:int = 1;
               var _loc6_:IRoomObject = _roomEngine.getRoomObject(_SafeStr_6583,1,_SafeStr_6843);
               if(_loc6_)
               {
                  if(param4 != null)
                  {
                     (null.getModel() as IRoomObjectModelController).setString("furniture_extras",param4);
                  }
               }
               updatePreviewRoomView();
            }
         }
         return -1;
      }
      
      public function addWallItemIntoRoom(param1:int, param2:IVector3d, param3:String) : int
      {
         if(isRoomEngineReady)
         {
            if(_SafeStr_6843 == 20 && _SafeStr_7996 == param1 && _SafeStr_8138 == param3)
            {
               return 1;
            }
            reset(false);
            _SafeStr_7996 = param1;
            _SafeStr_6843 = 20;
            _SafeStr_8138 = param3;
            if(_roomEngine.addObjectWallItem(_SafeStr_6583,1,param1,new Vector3d(0.5,2.3,1.8),param2,0,param3,0,0,"",-1,false))
            {
               _previousAutomaticStateChangeTime = getTimer();
               _SafeStr_7647 = true;
               return 1;
            }
         }
         return -1;
      }
      
      public function addAvatarIntoRoom(param1:String, param2:int) : int
      {
         if(isRoomEngineReady)
         {
            reset(false);
            _SafeStr_7996 = 1;
            _SafeStr_6843 = 100;
            _SafeStr_8138 = param1;
            if(_roomEngine.addObjectUser(_SafeStr_6583,1,new Vector3d(2,2,0),new Vector3d(90,0,0),135,1,param1))
            {
               _previousAutomaticStateChangeTime = getTimer();
               _SafeStr_7647 = true;
               updateUserGesture(1);
               updateUserEffect(param2);
               updateUserPosture("std");
            }
            updatePreviewRoomView();
            return 1;
         }
         return -1;
      }
      
      public function updateUserPosture(param1:String, param2:String = "") : void
      {
         if(isRoomEngineReady)
         {
            _roomEngine.updateObjectUserPosture(_SafeStr_6583,1,param1,param2);
         }
      }
      
      public function updateUserGesture(param1:int) : void
      {
         if(isRoomEngineReady)
         {
            _roomEngine.updateObjectUserGesture(_SafeStr_6583,1,param1);
         }
      }
      
      public function updateUserEffect(param1:int) : void
      {
         if(isRoomEngineReady)
         {
            _roomEngine.updateObjectUserEffect(_SafeStr_6583,1,param1);
         }
      }
      
      public function updateObjectUserFigure(param1:String, param2:String = null, param3:String = null, param4:Boolean = false) : Boolean
      {
         if(isRoomEngineReady)
         {
            return _roomEngine.updateObjectUserFigure(_SafeStr_6583,1,param1,param2,param3,param4);
         }
         return false;
      }
      
      public function updateObjectUserAction(param1:String, param2:int, param3:String = null) : void
      {
         if(isRoomEngineReady)
         {
            _roomEngine.updateObjectUserAction(_SafeStr_6583,1,param1,param2,param3);
         }
      }
      
      public function changeRoomObjectState() : void
      {
         if(isRoomEngineReady)
         {
            _SafeStr_7647 = false;
            if(_SafeStr_6843 != 100)
            {
               _roomEngine.changeObjectState(_SafeStr_6583,1,_SafeStr_6843);
            }
         }
      }
      
      private function checkAutomaticRoomObjectStateChange() : void
      {
         var _loc1_:int = 0;
         if(_SafeStr_7647)
         {
            _loc1_ = getTimer();
            if(_loc1_ > _previousAutomaticStateChangeTime + 2500)
            {
               _previousAutomaticStateChangeTime = _loc1_;
               if(isRoomEngineReady)
               {
                  _roomEngine.changeObjectState(_SafeStr_6583,1,_SafeStr_6843);
               }
            }
         }
      }
      
      public function getRoomCanvas(param1:int, param2:int) : DisplayObject
      {
         if(_roomEngine)
         {
            var _loc3_:DisplayObject = _roomEngine.createRoomCanvas(_SafeStr_6583,1,param1,param2,_SafeStr_6933);
            _roomEngine.setRoomCanvasMask(_SafeStr_6583,1,true);
            var _loc4_:IRoomGeometry = _roomEngine.getRoomCanvasGeometry(_SafeStr_6583,1);
            if(_loc4_ != null)
            {
               null.adjustLocation(new Vector3d(2,2,0),30);
            }
            _currentPreviewCanvasWidth = param1;
            _SafeStr_7616 = param2;
            return null;
         }
         return null;
      }
      
      public function modifyRoomCanvas(param1:int, param2:int) : void
      {
         if(_roomEngine)
         {
            _currentPreviewCanvasWidth = param1;
            _SafeStr_7616 = param2;
            _roomEngine.modifyRoomCanvas(_SafeStr_6583,1,param1,param2);
         }
      }
      
      public function set addViewOffset(param1:Point) : void
      {
         _addViewOffset = param1;
      }
      
      public function get addViewOffset() : Point
      {
         return _addViewOffset;
      }
      
      private function updatePreviewObjectBoundingRectangle(param1:Point) : void
      {
         var _loc2_:Rectangle = null;
         var _loc3_:Rectangle = _roomEngine.getRoomObjectBoundingRectangle(_SafeStr_6583,1,_SafeStr_6843,1);
         if(_loc3_ != null && param1 != null)
         {
            _loc3_.offset(-(_currentPreviewCanvasWidth >> 1),-(_SafeStr_7616 >> 1));
            _loc3_.offset(-param1.x,-param1.y);
            if(_currentPreviewRectangle == null)
            {
               _currentPreviewRectangle = _loc3_;
            }
            else
            {
               _loc2_ = _currentPreviewRectangle.union(_loc3_);
               if(_loc2_.width - _currentPreviewRectangle.width > _currentPreviewCanvasWidth - _currentPreviewRectangle.width >> 1 || _loc2_.height - _currentPreviewRectangle.height > _SafeStr_7616 - _currentPreviewRectangle.height >> 1 || _currentPreviewRectangle.width < 1 || _currentPreviewRectangle.height < 1)
               {
                  _currentPreviewRectangle = _loc2_;
               }
            }
         }
      }
      
      private function validatePreviewSize(param1:Point) : Point
      {
         var _loc2_:IRoomGeometry = null;
         if(_currentPreviewRectangle.width < 1 || _currentPreviewRectangle.height < 1)
         {
            return param1;
         }
         if(isRoomEngineReady)
         {
            _loc2_ = _roomEngine.getRoomCanvasGeometry(_SafeStr_6583,1);
            if(_currentPreviewRectangle.width > _currentPreviewCanvasWidth * (1 + 0.25) || _currentPreviewRectangle.height > _SafeStr_7616 * (1 + 0.25))
            {
               if((_roomEngine as _SafeCls_54).getBoolean("zoom.enabled"))
               {
                  if(_roomEngine.getRoomCanvasScale(_SafeStr_6583,1) != 0.5)
                  {
                     _roomEngine.setRoomCanvasScale(_SafeStr_6583,1,0.5,null,null,false,false,true);
                     _SafeStr_6933 = 32;
                     _SafeStr_7832 = true;
                     param1.x >>= 1;
                     param1.y >>= 1;
                     _currentPreviewRectangle.left >>= 2;
                     _currentPreviewRectangle.right >>= 2;
                     _currentPreviewRectangle.top >>= 2;
                     _currentPreviewRectangle.bottom >>= 2;
                  }
               }
               else if(_loc2_.isZoomedIn())
               {
                  _loc2_.performZoomOut();
                  _SafeStr_6933 = 32;
                  _SafeStr_7832 = true;
                  param1.x >>= 1;
                  param1.y >>= 1;
                  _currentPreviewRectangle.left >>= 2;
                  _currentPreviewRectangle.right >>= 2;
                  _currentPreviewRectangle.top >>= 2;
                  _currentPreviewRectangle.bottom >>= 2;
               }
            }
            else if(_currentPreviewRectangle.width << 1 < _currentPreviewCanvasWidth * (1 + 0.25) - 5 && _currentPreviewRectangle.height << 1 < _SafeStr_7616 * (1 + 0.25) - 5)
            {
               if((_roomEngine as _SafeCls_54).getBoolean("zoom.enabled"))
               {
                  if(_roomEngine.getRoomCanvasScale(_SafeStr_6583,1) != 1 && !_SafeStr_7832)
                  {
                     _roomEngine.setRoomCanvasScale(_SafeStr_6583,1,1,null,null,false,false,true);
                     _SafeStr_6933 = 64;
                     param1.x <<= 1;
                     param1.y <<= 1;
                  }
               }
               else if(!_loc2_.isZoomedIn() && !_SafeStr_7832)
               {
                  _loc2_.performZoomIn();
                  _SafeStr_6933 = 64;
                  param1.x <<= 1;
                  param1.y <<= 1;
               }
            }
         }
         return param1;
      }
      
      public function zoomIn() : void
      {
         var _loc1_:IRoomGeometry = null;
         if(isRoomEngineReady)
         {
            if((_roomEngine as _SafeCls_54).getBoolean("zoom.enabled"))
            {
               _roomEngine.setRoomCanvasScale(_SafeStr_6583,1,1);
            }
            _loc1_ = _roomEngine.getRoomCanvasGeometry(_SafeStr_6583,1);
            if(!_loc1_)
            {
               return;
            }
            _loc1_.performZoomIn();
         }
         _SafeStr_6933 = 64;
      }
      
      public function zoomOut() : void
      {
         var _loc1_:IRoomGeometry = null;
         if(isRoomEngineReady)
         {
            if((_roomEngine as _SafeCls_54).getBoolean("zoom.enabled"))
            {
               _roomEngine.setRoomCanvasScale(_SafeStr_6583,1,0.5);
            }
            else
            {
               _loc1_ = _roomEngine.getRoomCanvasGeometry(_SafeStr_6583,1);
               if(!_loc1_)
               {
                  return;
               }
               _loc1_.performZoomOut();
            }
         }
         _SafeStr_6933 = 32;
      }
      
      public function updateAvatarDirection(param1:int, param2:int) : void
      {
         if(isRoomEngineReady)
         {
            _roomEngine.updateObjectUser(_SafeStr_6583,1,new Vector3d(2,2,0),new Vector3d(2,2,0),false,0,new Vector3d(param1 * 45,0,0),param2 * 45);
         }
      }
      
      public function updateObjectRoom(param1:String = null, param2:String = null, param3:String = null, param4:Boolean = false) : Boolean
      {
         if(isRoomEngineReady)
         {
            return _roomEngine.updateObjectRoom(_SafeStr_6583,param1,param2,param3,false);
         }
         return false;
      }
      
      public function updateRoomWallsAndFloorVisibility(param1:Boolean, param2:Boolean = true) : void
      {
         if(isRoomEngineReady)
         {
            _roomEngine.updateObjectRoomVisibilities(_SafeStr_6583,param1,param2);
         }
      }
      
      private function getCanvasOffset(param1:Point) : Point
      {
         var _loc7_:Number = NaN;
         if(_currentPreviewRectangle.width < 1 || _currentPreviewRectangle.height < 1)
         {
            return param1;
         }
         var _loc4_:* = -(_currentPreviewRectangle.left + _currentPreviewRectangle.right) >> 1;
         var _loc2_:* = -(_currentPreviewRectangle.top + _currentPreviewRectangle.bottom) >> 1;
         var _loc3_:* = _SafeStr_7616 - _currentPreviewRectangle.height >> 1;
         if(_loc3_ > 10)
         {
            _loc2_ += Math.min(15,_loc3_ - 10);
         }
         else if(_SafeStr_6843 != 100)
         {
            _loc2_ += 5 - Math.max(0,_loc3_ / 2);
         }
         else
         {
            _loc2_ -= 5 - Math.min(0,_loc3_ / 2);
         }
         _loc2_ += _addViewOffset.y;
         _loc4_ += _addViewOffset.x;
         var _loc5_:int = _loc4_ - param1.x;
         var _loc6_:int = _loc2_ - param1.y;
         if(_loc5_ != 0 || _loc6_ != 0)
         {
            _loc7_ = Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_);
            if(_loc7_ > 10)
            {
               _loc4_ = param1.x + _loc5_ * 10 / _loc7_;
               _loc2_ = param1.y + _loc6_ * 10 / _loc7_;
            }
            return new Point(_loc4_,_loc2_);
         }
         return null;
      }
      
      public function updatePreviewRoomView(param1:Boolean = false) : void
      {
         var _loc3_:Point = null;
         var _loc4_:int = 0;
         var _loc2_:Point = null;
         if(_disableUpdate && !param1)
         {
            return;
         }
         checkAutomaticRoomObjectStateChange();
         if(isRoomEngineReady)
         {
            _loc3_ = _roomEngine.getRoomCanvasScreenOffset(_SafeStr_6583,1);
            if(_loc3_ != null)
            {
               updatePreviewObjectBoundingRectangle(_loc3_);
               if(_currentPreviewRectangle != null)
               {
                  _loc4_ = _SafeStr_6933;
                  _loc3_ = validatePreviewSize(_loc3_);
                  _loc2_ = getCanvasOffset(_loc3_);
                  if(_loc2_ != null)
                  {
                     _roomEngine.setRoomCanvasScreenOffset(_SafeStr_6583,1,_loc2_);
                  }
                  if(_SafeStr_6933 != _loc4_)
                  {
                     _currentPreviewRectangle = null;
                  }
               }
            }
         }
      }
      
      public function set disableUpdate(param1:Boolean) : void
      {
         _disableUpdate = param1;
      }
      
      public function set disableRoomEngineUpdate(param1:Boolean) : void
      {
         if(isRoomEngineReady)
         {
            _roomEngine.disableUpdate = param1;
         }
      }
      
      public function get previewRoomId() : int
      {
         return _SafeStr_6583;
      }
      
      private function onRoomInitialized(param1:RoomEngineEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:* = param1.type;
         if("REE_INITIALIZED" === _loc2_)
         {
            if(param1.roomId == _SafeStr_6583)
            {
               if(_roomEngine)
               {
                  _roomEngine.updateObjectRoom(_SafeStr_6583,"110","99999");
               }
            }
         }
      }
      
      private function onRoomObjectAdded(param1:RoomEngineObjectEvent) : void
      {
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         if(param1.roomId == _SafeStr_6583 && param1.objectId == 1 && param1.category == _SafeStr_6843)
         {
            _currentPreviewRectangle = null;
            _SafeStr_7832 = false;
            var _loc3_:IRoomObject = _roomEngine.getRoomObject(param1.roomId,param1.objectId,param1.category);
            if(null != null)
            {
               _loc4_ = Number(null.getModel().getNumber("furniture_size_z"));
               _loc2_ = Number(null.getModel().getNumber("furniture_center_z"));
               if(!isNaN(_loc4_) && !isNaN(_loc2_))
               {
                  _roomEngine.updateObjectWallItemLocation(param1.roomId,param1.objectId,new Vector3d(0.5,2.3,(3.6 - _loc4_) / 2 + _loc2_));
               }
            }
         }
      }
      
      public function updateRoomEngine() : void
      {
         if(isRoomEngineReady)
         {
            _roomEngine.runUpdate();
         }
      }
      
      public function getGenericRoomObjectImage(param1:String, param2:String, param3:IVector3d, param4:int, param5:_SafeCls_5993, param6:uint = 0, param7:String = null, param8:IStuffData = null, param9:int = -1, param10:int = -1, param11:String = null) : _SafeCls_6123
      {
         if(isRoomEngineReady)
         {
            return _roomEngine.getGenericRoomObjectImage(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         }
         return null;
      }
      
      public function getRoomObjectImage(param1:int, param2:IVector3d, param3:int, param4:_SafeCls_5993, param5:uint = 0) : _SafeCls_6123
      {
         if(isRoomEngineReady)
         {
            return _roomEngine.getRoomObjectImage(_SafeStr_6583,1,param1,param2,param3,param4,param5);
         }
         return null;
      }
      
      public function getRoomObjectCurrentImage() : BitmapData
      {
         var _loc2_:IRoomObject = null;
         var _loc1_:IRoomObjectVisualization = null;
         if(isRoomEngineReady)
         {
            _loc2_ = _roomEngine.getRoomObject(_SafeStr_6583,1,100);
            if(_loc2_)
            {
               _loc1_ = _loc2_.getVisualization();
               if(_loc1_)
               {
                  return _loc1_.getImage(16777215,-1);
               }
            }
         }
         return null;
      }
      
      public function get isRoomEngineReady() : Boolean
      {
         return _roomEngine != null && _roomEngine.isInitialized;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_2044 = "_-K1o"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeStr_6583 = "_-W1Z"
 * @identifier _SafeStr_6843 = "_-g1g"
 * @identifier _SafeStr_6933 = "_-yc"
 * @identifier _SafeStr_7616 = "_-C2e"
 * @identifier _SafeStr_7647 = "_-n18"
 * @identifier _SafeStr_7832 = "_-c1e"
 * @identifier _SafeStr_7996 = "_-G2p"
 * @identifier _SafeStr_8138 = "_-f4"
 */
