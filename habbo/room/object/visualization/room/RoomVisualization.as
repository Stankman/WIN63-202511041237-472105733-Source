package com.sulake.habbo.room.object.visualization.room
{
   import com.sulake.core.assets.AssetLibrary;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.habbo.room.object.RoomPlaneBitmapMaskParser;
   import com.sulake.habbo.room.object.RoomPlaneParser;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.enum.RoomObjectSpriteType;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.IRoomPlane;
   import com.sulake.room.object.visualization.RoomObjectSpriteVisualization;
   import com.sulake.room.object.visualization._SafeCls_6091;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class RoomVisualization extends RoomObjectSpriteVisualization implements _SafeCls_6091
   {
      
      public static const _SafeStr_10458:int = 16777215;
      
      public static const _SafeStr_10586:int = 14540253;
      
      public static const FLOOR_COLOR_RIGHT:int = 12303291;
      
      private static const _SafeStr_11005:int = 16777215;
      
      private static const WALL_COLOR_SIDE:int = 13421772;
      
      private static const WALL_COLOR_BOTTOM:int = 10066329;
      
      private static const WALL_COLOR_BORDER:int = 10066329;
      
      public static const LANDSCAPE_COLOR_TOP:int = 16777215;
      
      public static const LANDSCAPE_COLOR_SIDE:int = 13421772;
      
      public static const LANDSCAPE_COLOR_BOTTOM:int = 10066329;
      
      private static const ROOM_DEPTH_OFFSET:Number = 1000;
      
      protected var _SafeStr_2158:RoomVisualizationData = null;
      
      private var _SafeStr_7240:AssetLibrary = null;
      
      private var _SafeStr_6610:RoomPlaneParser = null;
      
      private var _SafeStr_2140:Array = [];
      
      private var _SafeStr_7398:Dictionary = new Dictionary();
      
      private var _SafeStr_8997:Boolean = false;
      
      private var _SafeStr_6819:Array = [];
      
      private var _visiblePlaneSpriteNumbers:Array = [];
      
      private var _boundingRectangle:Rectangle = null;
      
      private var _SafeStr_7366:RoomPlaneBitmapMaskParser = null;
      
      private var _SafeStr_2510:String = null;
      
      private var _SafeStr_2755:String = null;
      
      private var _SafeStr_2507:String = null;
      
      private var _SafeStr_2350:Number = NaN;
      
      private var _SafeStr_2438:Number = NaN;
      
      private var _floorHoleUpdateTime:Number = NaN;
      
      private var _SafeStr_8819:String = null;
      
      private var _backgroundColor:uint = 16777215;
      
      private var _backgroundRed:int = 255;
      
      private var _backgroundGreen:int = 255;
      
      private var _backgroundBlue:int = 255;
      
      private var _SafeStr_8084:int = 0;
      
      private var _lastUpdateTime:int = -1000;
      
      private const _SafeStr_10311:int = 250;
      
      private var _SafeStr_8749:int = -1;
      
      private var _SafeStr_8537:Number = 0;
      
      private var _SafeStr_9558:Number = 0;
      
      private var _SafeStr_9609:Number = 0;
      
      private var _SafeStr_8747:Number = 0;
      
      private var _SafeStr_7055:Array = [];
      
      private var _highlightAreaX:int = 0;
      
      private var _highlightAreaY:int = 0;
      
      private var _highlightAreaWidth:int = 0;
      
      private var _highlightAreaHeight:int = 0;
      
      private var _highlightFilter:Array;
      
      public function RoomVisualization()
      {
         super();
         _SafeStr_7240 = new AssetLibrary("room visualization");
         _SafeStr_6610 = new RoomPlaneParser();
         _SafeStr_7366 = new RoomPlaneBitmapMaskParser();
         _SafeStr_7055[0] = false;
         _SafeStr_7055[2] = true;
         _SafeStr_7055[1] = true;
         _SafeStr_7055[3] = true;
      }
      
      public function get floorRelativeDepth() : Number
      {
         return 1000 + 0.1;
      }
      
      public function get wallRelativeDepth() : Number
      {
         return 1000 + 0.5;
      }
      
      public function get wallAdRelativeDepth() : Number
      {
         return 1000 + 0.49;
      }
      
      public function get planeCount() : int
      {
         return _SafeStr_2140.length;
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         var _loc2_:IAsset = null;
         super.dispose();
         if(_SafeStr_7240 != null)
         {
            _loc1_ = 0;
            while(_loc1_ < _SafeStr_7240.numAssets)
            {
               _loc2_ = _SafeStr_7240.getAssetByIndex(_loc1_);
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
               _loc1_++;
            }
            _SafeStr_7240.dispose();
            _SafeStr_7240 = null;
         }
         resetRoomPlanes();
         _SafeStr_2140 = null;
         _SafeStr_7398 = null;
         _SafeStr_6819 = null;
         _visiblePlaneSpriteNumbers = null;
         if(_SafeStr_6610 != null)
         {
            _SafeStr_6610.dispose();
            _SafeStr_6610 = null;
         }
         if(_SafeStr_7366 != null)
         {
            _SafeStr_7366.dispose();
            _SafeStr_7366 = null;
         }
         if(_SafeStr_2158 != null)
         {
            _SafeStr_2158.clearCache();
            _SafeStr_2158 = null;
         }
      }
      
      private function resetRoomPlanes() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RoomPlane = null;
         if(_SafeStr_2140 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_2140.length)
            {
               _loc1_ = _SafeStr_2140[_loc2_] as RoomPlane;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_2140 = [];
            _SafeStr_7398 = new Dictionary();
         }
         _SafeStr_8997 = false;
         _SafeStr_8084 += 1;
         reset();
      }
      
      override protected function reset() : void
      {
         super.reset();
         _SafeStr_2510 = null;
         _SafeStr_2755 = null;
         _SafeStr_2507 = null;
         _SafeStr_8819 = null;
         _SafeStr_8749 = -1;
         _SafeStr_8747 = 0;
      }
      
      override public function get boundingRectangle() : Rectangle
      {
         if(_boundingRectangle == null)
         {
            _boundingRectangle = super.boundingRectangle;
         }
         return new Rectangle(_boundingRectangle.x,_boundingRectangle.y,_boundingRectangle.width,_boundingRectangle.height);
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         reset();
         if(param1 == null || !(param1 is RoomVisualizationData))
         {
            return false;
         }
         _SafeStr_2158 = param1 as RoomVisualizationData;
         _SafeStr_2158.initializeAssetCollection(assetCollection);
         return true;
      }
      
      protected function defineSprites(param1:int = 0) : void
      {
         var _loc4_:* = 0;
         var _loc2_:RoomPlane = null;
         var _loc3_:IRoomObjectSprite = null;
         var _loc5_:int = int(_SafeStr_2140.length);
         createSprites(_loc5_);
         _loc4_ = param1;
         while(_loc4_ < _loc5_)
         {
            _loc2_ = _SafeStr_2140[_loc4_] as RoomPlane;
            _loc3_ = getSprite(_loc4_);
            if(_loc3_ != null && _loc2_ != null && _loc2_.leftSide != null && _loc2_.rightSide != null)
            {
               if(_loc2_.type == 1 && (_loc2_.leftSide.length < 1 || _loc2_.rightSide.length < 1))
               {
                  _loc3_.alphaTolerance = 256;
               }
               else
               {
                  _loc3_.alphaTolerance = 128;
               }
               if(_loc2_.type == 1)
               {
                  _loc3_.tag = "plane.wall@" + (_loc4_ + 1);
               }
               else if(_loc2_.type == 2)
               {
                  _loc3_.tag = "plane.floor@" + (_loc4_ + 1);
               }
               else
               {
                  _loc3_.tag = "plane@" + (_loc4_ + 1);
               }
               _loc3_.spriteType = RoomObjectSpriteType.ROOM_PLANE;
               if(_SafeStr_6610.isPlaneTemporaryHighlighter(_loc4_))
               {
                  _loc3_.filters = _highlightFilter;
                  _loc3_.skipMouseHandling = true;
                  _loc2_.extraDepth = -100;
                  _loc2_.isHighlighter = true;
               }
               else
               {
                  _loc3_.filters = [];
                  _loc3_.skipMouseHandling = false;
                  _loc2_.extraDepth = 0;
                  _loc2_.isHighlighter = false;
               }
            }
            _loc4_++;
         }
      }
      
      protected function initializeRoomPlanes() : void
      {
         if(_SafeStr_8997)
         {
            return;
         }
         var _loc1_:IRoomObject = object;
         if(_loc1_ == null)
         {
            return;
         }
         if(!isNaN(_SafeStr_2350))
         {
            _SafeStr_6610.floorThicknessMultiplier = _SafeStr_2350;
         }
         if(!isNaN(_SafeStr_2438))
         {
            _SafeStr_6610.wallThicknessMultiplier = _SafeStr_2438;
         }
         var _loc2_:String = _loc1_.getModel().getString("room_plane_xml");
         _SafeStr_6610.clearHighlightArea();
         if(!_SafeStr_6610.initializeFromXML(new XML(_loc2_)))
         {
            return;
         }
         _SafeStr_6610.initializeHighlightArea(_highlightAreaX,_highlightAreaY,_highlightAreaWidth,_highlightAreaHeight);
         createPlanesAndSprites();
      }
      
      private function createPlanesAndSprites(param1:int = 0) : void
      {
         var _loc8_:* = 0;
         var _loc4_:IVector3d = null;
         var _loc18_:IVector3d = null;
         var _loc11_:IVector3d = null;
         var _loc7_:Array = null;
         var _loc12_:int = 0;
         var _loc2_:RoomPlane = null;
         var _loc5_:IVector3d = null;
         var _loc19_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc10_:int = 0;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc23_:Number = getLandscapeWidth();
         var _loc17_:Number = getLandscapeHeight();
         var _loc22_:Number = 0;
         var _loc20_:IRoomObject = object;
         var _loc16_:int = int(_loc20_.getModel().getNumber("room_random_seed"));
         _loc8_ = param1;
         while(_loc8_ < _SafeStr_6610.planeCount)
         {
            _SafeStr_7398[_loc8_] = -1;
            _loc4_ = _SafeStr_6610.getPlaneLocation(_loc8_);
            _loc18_ = _SafeStr_6610.getPlaneLeftSide(_loc8_);
            _loc11_ = _SafeStr_6610.getPlaneRightSide(_loc8_);
            _loc7_ = _SafeStr_6610.getPlaneSecondaryNormals(_loc8_);
            _loc12_ = _SafeStr_6610.getPlaneType(_loc8_);
            _loc2_ = null;
            if(!(_loc4_ != null && _loc18_ != null && _loc11_ != null))
            {
               return;
            }
            _loc5_ = Vector3d.crossProduct(_loc18_,_loc11_);
            _loc16_ = _loc16_ * 7613 + 517;
            _loc2_ = null;
            if(_loc12_ == 1)
            {
               _loc19_ = _loc4_.x + _loc18_.x + 0.5;
               _loc21_ = _loc4_.y + _loc11_.y + 0.5;
               _loc13_ = int(_loc19_) - _loc19_;
               _loc14_ = int(_loc21_) - _loc21_;
               _loc2_ = new RoomPlane(_loc20_.getLocation(),_loc4_,_loc18_,_loc11_,2,true,_loc7_,_loc16_,-_loc13_,-_loc14_);
               if(_loc5_.z != 0)
               {
                  _loc2_.color = 16777215;
               }
               else
               {
                  _loc2_.color = _loc5_.x != 0 ? 12303291 : 14540253;
               }
               if(_SafeStr_2158 != null)
               {
                  _loc2_.rasterizer = _SafeStr_2158.floorRasterizer;
               }
            }
            else if(_loc12_ == 2)
            {
               _loc2_ = new RoomPlane(_loc20_.getLocation(),_loc4_,_loc18_,_loc11_,1,true,_loc7_,_loc16_);
               if(_loc18_.length < 1 || _loc11_.length < 1)
               {
                  _loc2_.hasTexture = false;
               }
               if(_loc5_.x == 0 && _loc5_.y == 0)
               {
                  _loc2_.color = 10066329;
               }
               else if(_loc5_.y > 0)
               {
                  _loc2_.color = 16777215;
               }
               else if(_loc5_.y == 0)
               {
                  _loc2_.color = 13421772;
               }
               else
               {
                  _loc2_.color = 10066329;
               }
               if(_SafeStr_2158 != null)
               {
                  _loc2_.rasterizer = _SafeStr_2158.wallRasterizer;
               }
            }
            else if(_loc12_ == 3)
            {
               _loc2_ = new RoomPlane(_loc20_.getLocation(),_loc4_,_loc18_,_loc11_,3,true,_loc7_,_loc16_,_loc22_,0,_loc23_,_loc17_);
               if(_loc5_.y > 0)
               {
                  _loc2_.color = 16777215;
               }
               else if(_loc5_.y == 0)
               {
                  _loc2_.color = 13421772;
               }
               else
               {
                  _loc2_.color = 10066329;
               }
               if(_SafeStr_2158 != null)
               {
                  _loc2_.rasterizer = _SafeStr_2158.landscapeRasterizer;
               }
               _loc22_ += _loc18_.length;
            }
            else if(_loc12_ == 4)
            {
               _loc2_ = new RoomPlane(_loc20_.getLocation(),_loc4_,_loc18_,_loc11_,1,true,_loc7_,_loc16_);
               if(_loc18_.length < 1 || _loc11_.length < 1)
               {
                  _loc2_.hasTexture = false;
               }
               if(_loc5_.x == 0 && _loc5_.y == 0)
               {
                  _loc2_.color = 10066329;
               }
               else if(_loc5_.y > 0)
               {
                  _loc2_.color = 16777215;
               }
               else if(_loc5_.y == 0)
               {
                  _loc2_.color = 13421772;
               }
               else
               {
                  _loc2_.color = 10066329;
               }
               if(_SafeStr_2158 != null)
               {
                  _loc2_.rasterizer = _SafeStr_2158.wallAdRasterizr;
               }
            }
            if(_loc2_ != null)
            {
               _loc2_.maskManager = _SafeStr_2158.maskManager;
               _loc10_ = 0;
               while(_loc10_ < _SafeStr_6610.getPlaneMaskCount(_loc8_))
               {
                  _loc6_ = _SafeStr_6610.getPlaneMaskLeftSideLoc(_loc8_,_loc10_);
                  _loc3_ = _SafeStr_6610.getPlaneMaskRightSideLoc(_loc8_,_loc10_);
                  _loc15_ = _SafeStr_6610.getPlaneMaskLeftSideLength(_loc8_,_loc10_);
                  _loc9_ = _SafeStr_6610.getPlaneMaskRightSideLength(_loc8_,_loc10_);
                  _loc2_.addRectangleMask(_loc6_,_loc3_,_loc15_,_loc9_);
                  _loc10_++;
               }
               _SafeStr_7398[_loc8_] = _SafeStr_2140.length;
               _SafeStr_2140.push(_loc2_);
            }
            _loc8_++;
         }
         _SafeStr_8997 = true;
         defineSprites(param1);
      }
      
      public function initializeHighlightArea(param1:int, param2:int, param3:int, param4:int, param5:Array) : void
      {
         clearHighlightArea();
         _highlightAreaX = param1;
         _highlightAreaY = param2;
         _highlightAreaWidth = param3;
         _highlightAreaHeight = param4;
         _highlightFilter = param5;
         _SafeStr_6610.initializeHighlightArea(param1,param2,param3,param4);
         createPlanesAndSprites(_SafeStr_2140.length);
         reset();
      }
      
      public function clearHighlightArea() : void
      {
         _highlightAreaX = 0;
         _highlightAreaY = 0;
         _highlightAreaWidth = 0;
         _highlightAreaHeight = 0;
         var _loc3_:int = _SafeStr_6610.clearHighlightArea();
         var _loc4_:int = 0;
         var _loc1_:int = _SafeStr_6610.planeCount;
         while(0 < _SafeStr_6610.planeCount + _loc3_)
         {
            var _loc2_:int = int(_SafeStr_7398[0]);
            _loc4_ += 1;
            _SafeStr_7398[0] = -1;
            _loc1_ = 0 + 1;
         }
         _SafeStr_2140 = _SafeStr_2140.slice(0,_SafeStr_2140.length - _loc4_);
         createSprites(_SafeStr_2140.length);
         reset();
      }
      
      private function getLandscapeWidth() : Number
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6610.planeCount)
         {
            _loc3_ = _SafeStr_6610.getPlaneType(_loc2_);
            if(_loc3_ == 3)
            {
               var _loc1_:IVector3d = _SafeStr_6610.getPlaneLeftSide(_loc2_);
               var _loc4_:Number = 0 + null.length;
            }
            _loc2_++;
         }
         return 0;
      }
      
      private function getLandscapeHeight() : Number
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6610.planeCount)
         {
            _loc4_ = _SafeStr_6610.getPlaneType(_loc2_);
            if(_loc4_ == 3)
            {
               var _loc3_:IVector3d = _SafeStr_6610.getPlaneRightSide(_loc2_);
               if(null.length > 0)
               {
                  var _loc1_:Number = Number(null.length);
               }
            }
            _loc2_++;
         }
         return 0;
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         var _loc8_:int = 0;
         var _loc16_:int = 0;
         var _loc14_:IRoomObjectSprite = null;
         var _loc5_:RoomPlane = null;
         var _loc7_:* = 0;
         var _loc11_:* = 0;
         var _loc6_:* = 0;
         var _loc10_:* = 0;
         var _loc13_:* = 0;
         var _loc12_:IRoomObject = object;
         if(_loc12_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         var _loc9_:Boolean = updateGeometry(param1);
         var _loc15_:IRoomObjectModel = _loc12_.getModel();
         var _loc18_:Boolean = false;
         if(updatePlaneThicknesses(_loc15_))
         {
            _loc18_ = true;
         }
         if(updateFloorHoles(_loc15_))
         {
            _loc18_ = true;
         }
         initializeRoomPlanes();
         _loc18_ = updateMasksAndColors(_loc15_);
         var _loc17_:* = param2;
         if(_loc17_ < _lastUpdateTime + 250 && !_loc9_ && !_loc18_)
         {
            return;
         }
         if(updatePlaneTexturesAndVisibilities(_loc15_))
         {
            if(!_loc18_)
            {
               _loc18_ = true;
            }
         }
         if(updatePlanes(param1,_loc9_,param2))
         {
            if(!_loc18_)
            {
               _loc18_ = true;
            }
         }
         if(_loc18_)
         {
            _loc8_ = 0;
            while(_loc8_ < _SafeStr_6819.length)
            {
               _loc16_ = int(_visiblePlaneSpriteNumbers[_loc8_]);
               _loc14_ = getSprite(_loc16_);
               _loc5_ = _SafeStr_6819[_loc8_] as RoomPlane;
               if(_loc14_ != null && _loc5_ != null && _loc5_.type != 3)
               {
                  _loc7_ = _loc5_.color;
                  _loc11_ = (_loc7_ & 0xFF) * _backgroundBlue / 255;
                  _loc6_ = (_loc7_ >> 8 & 0xFF) * _backgroundGreen / 255;
                  _loc10_ = (_loc7_ >> 16 & 0xFF) * _backgroundRed / 255;
                  _loc13_ = uint(_loc7_ >> 24);
                  _loc7_ = uint((_loc13_ << 24) + (_loc10_ << 16) + (_loc6_ << 8) + _loc11_);
                  _loc14_.color = _loc7_;
               }
               _loc8_++;
            }
            increaseUpdateId();
         }
         _SafeStr_6733 = _loc15_.getUpdateID();
         _lastUpdateTime = _loc17_;
      }
      
      private function updateGeometry(param1:IRoomGeometry) : Boolean
      {
         if(param1.updateId != _SafeStr_8749)
         {
            _SafeStr_8749 = param1.updateId;
            _boundingRectangle = null;
            var _loc2_:IVector3d = param1.direction;
         }
         return false;
      }
      
      private function updateMasksAndColors(param1:IRoomObjectModel) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:* = 0;
         if(_SafeStr_6733 != param1.getUpdateID())
         {
            _loc2_ = param1.getString("room_plane_mask_xml");
            if(_loc2_ != _SafeStr_8819)
            {
               updatePlaneMasks(_loc2_);
               _SafeStr_8819 = _loc2_;
               var _loc4_:Boolean = true;
            }
            _loc3_ = uint(param1.getNumber("room_background_color"));
            if(_loc3_ != _backgroundColor)
            {
               _backgroundColor = _loc3_;
               _backgroundBlue = _backgroundColor & 0xFF;
               _backgroundGreen = _backgroundColor >> 8 & 0xFF;
               _backgroundRed = _backgroundColor >> 16 & 0xFF;
               _loc4_ = true;
            }
         }
         return false;
      }
      
      private function updatePlaneTexturesAndVisibilities(param1:IRoomObjectModel) : Boolean
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc2_:String = null;
         var _loc3_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc4_:Boolean = false;
         if(_SafeStr_6733 != param1.getUpdateID())
         {
            _loc5_ = param1.getString("room_wall_type");
            _loc6_ = param1.getString("room_floor_type");
            _loc2_ = param1.getString("room_landscape_type");
            updatePlaneTextureTypes(_loc6_,_loc5_,_loc2_);
            _loc3_ = Boolean(param1.getNumber("room_floor_visibility"));
            _loc7_ = Boolean(param1.getNumber("room_wall_visibility"));
            _loc4_ = Boolean(param1.getNumber("room_landscape_visibility"));
            updatePlaneTypeVisibilities(_loc3_,_loc7_,_loc4_);
            return true;
         }
         return false;
      }
      
      private function updatePlaneThicknesses(param1:IRoomObjectModel) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(_SafeStr_6733 != param1.getUpdateID())
         {
            _loc3_ = Number(param1.getNumber("room_floor_thickness"));
            _loc2_ = Number(param1.getNumber("room_wall_thickness"));
            if(!isNaN(_loc3_) && !isNaN(_loc2_) && (_loc3_ != _SafeStr_2350 || _loc2_ != _SafeStr_2438))
            {
               _SafeStr_2350 = _loc3_;
               _SafeStr_2438 = _loc2_;
               resetRoomPlanes();
               return true;
            }
         }
         return false;
      }
      
      private function updateFloorHoles(param1:IRoomObjectModel) : Boolean
      {
         var _loc2_:Number = NaN;
         if(_SafeStr_6733 != param1.getUpdateID())
         {
            _loc2_ = Number(param1.getNumber("room_floor_hole_update_time"));
            if(!isNaN(_loc2_) && _loc2_ != _floorHoleUpdateTime)
            {
               _floorHoleUpdateTime = _loc2_;
               resetRoomPlanes();
               return true;
            }
         }
         return false;
      }
      
      protected function updatePlaneTextureTypes(param1:String, param2:String, param3:String) : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:RoomPlane = null;
         if(param1 != _SafeStr_2755)
         {
            _SafeStr_2755 = param1;
         }
         else
         {
            param1 = null;
         }
         if(param2 != _SafeStr_2510)
         {
            _SafeStr_2510 = param2;
         }
         else
         {
            param2 = null;
         }
         if(param3 != _SafeStr_2507)
         {
            _SafeStr_2507 = param3;
         }
         else
         {
            param3 = null;
         }
         if(param1 == null && param2 == null && param3 == null)
         {
            return false;
         }
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_2140.length)
         {
            _loc4_ = _SafeStr_2140[_loc5_] as RoomPlane;
            if(_loc4_ != null)
            {
               if(_loc4_.type == 2 && param1 != null)
               {
                  _loc4_.id = param1;
               }
               else if(_loc4_.type == 1 && param2 != null)
               {
                  _loc4_.id = param2;
               }
               else if(_loc4_.type == 3 && param3 != null)
               {
                  _loc4_.id = param3;
               }
            }
            _loc5_++;
         }
         return true;
      }
      
      private function updatePlaneTypeVisibilities(param1:Boolean, param2:Boolean, param3:Boolean) : void
      {
         if(param1 != _SafeStr_7055[2] || param2 != _SafeStr_7055[1] || param3 != _SafeStr_7055[3])
         {
            _SafeStr_7055[2] = param1;
            _SafeStr_7055[1] = param2;
            _SafeStr_7055[3] = param3;
            _SafeStr_6819 = [];
            _visiblePlaneSpriteNumbers = [];
         }
      }
      
      protected function updatePlanes(param1:IRoomGeometry, param2:Boolean, param3:int) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc11_:IRoomObject = object;
         if(_loc11_ == null)
         {
            return false;
         }
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_8084 = _SafeStr_8084 + 1;
         if(param2)
         {
            _SafeStr_6819 = [];
            _visiblePlaneSpriteNumbers = [];
         }
         var _loc5_:* = param3;
         var _loc6_:Array = _SafeStr_6819;
         if(_SafeStr_6819.length == 0)
         {
            _loc6_ = _SafeStr_2140;
         }
         var _loc14_:Boolean = false;
         var _loc7_:* = _SafeStr_6819.length > 0;
         var _loc8_:int = 0;
         while(0 < _loc6_.length)
         {
            var _loc9_:int = 0;
            if(_loc7_)
            {
               _loc9_ = int(_visiblePlaneSpriteNumbers[0]);
            }
            var _loc12_:IRoomObjectSprite = getSprite(0);
            if(_loc12_ != null)
            {
               var _loc4_:RoomPlane = _loc6_[0] as RoomPlane;
               if(_loc4_ != null)
               {
                  null.planeId = null.uniqueId;
                  if(null.update(param1,_loc5_))
                  {
                     if(null.visible)
                     {
                        _loc10_ = null.relativeDepth + floorRelativeDepth + 0 / 1000;
                        if(null.type != 2)
                        {
                           _loc10_ = null.relativeDepth + wallRelativeDepth + 0 / 1000;
                           if(null.leftSide.length < 1 || null.rightSide.length < 1)
                           {
                              _loc10_ += 1000 * 0.5;
                           }
                        }
                        var _loc13_:String = "plane " + 0 + " " + param1.scale;
                        updateSprite(null,null,null,_loc10_);
                     }
                     _loc14_ = true;
                  }
                  if(null.visible != (null.visible && _SafeStr_7055[null.type]))
                  {
                     null.visible = !null.visible;
                     _loc14_ = true;
                  }
                  if(null.visible)
                  {
                     if(!_loc7_)
                     {
                        _SafeStr_6819.push(null);
                        _visiblePlaneSpriteNumbers.push(0);
                     }
                  }
               }
               else
               {
                  null.planeId = 0;
                  if(null.visible)
                  {
                     null.visible = false;
                     _loc14_ = true;
                  }
               }
            }
            _loc8_++;
         }
         return _loc14_;
      }
      
      private function updateSprite(param1:IRoomObjectSprite, param2:RoomPlane, param3:String, param4:Number) : void
      {
         var _loc5_:Point = param2.offset;
         param1.offsetX = -_loc5_.x;
         param1.offsetY = -_loc5_.y;
         param1.relativeDepth = param4;
         param1.color = param2.color;
         param1.asset = getPlaneBitmap(param2,param3);
         param1.assetName = param3 + "_" + _SafeStr_8084;
      }
      
      private function getPlaneBitmap(param1:RoomPlane, param2:String) : BitmapData
      {
         var _loc5_:BitmapData = null;
         var _loc4_:BitmapDataAsset = _SafeStr_7240.getAssetByName(param2) as BitmapDataAsset;
         if(_loc4_ == null)
         {
            _loc4_ = new BitmapDataAsset(_SafeStr_7240.getAssetTypeDeclarationByClass(BitmapDataAsset));
            _SafeStr_7240.setAsset(param2,_loc4_);
         }
         var _loc3_:BitmapData = param1.cloneBitmapData();
         if(_loc3_ != null)
         {
            _loc5_ = _loc4_.content as BitmapData;
            if(_loc5_ != null)
            {
               _loc5_.dispose();
            }
            _loc4_.setUnknownContent(_loc3_);
         }
         return _loc3_;
      }
      
      protected function updatePlaneMasks(param1:String) : void
      {
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:String = null;
         var _loc9_:IVector3d = null;
         var _loc12_:String = null;
         var _loc13_:int = 0;
         var _loc18_:IVector3d = null;
         var _loc8_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc15_:int = 0;
         var _loc4_:int = 0;
         if(param1 == null)
         {
            return;
         }
         var _loc17_:XML = XML(param1);
         _SafeStr_7366.initialize(_loc17_);
         var _loc2_:RoomPlane = null;
         var _loc14_:Array = [];
         var _loc16_:Array = [];
         var _loc6_:Boolean = false;
         _loc10_ = 0;
         while(_loc10_ < _SafeStr_2140.length)
         {
            _loc2_ = _SafeStr_2140[_loc10_] as RoomPlane;
            if(_loc2_ != null)
            {
               _loc2_.resetBitmapMasks();
               if(_loc2_.type == 3)
               {
                  _loc14_.push(_loc10_);
               }
            }
            _loc10_++;
         }
         _loc11_ = 0;
         while(_loc11_ < _SafeStr_7366.maskCount)
         {
            _loc7_ = _SafeStr_7366.getMaskType(_loc11_);
            _loc9_ = _SafeStr_7366.getMaskLocation(_loc11_);
            _loc12_ = _SafeStr_7366.getMaskCategory(_loc11_);
            if(_loc9_ != null)
            {
               _loc13_ = 0;
               while(_loc13_ < _SafeStr_2140.length)
               {
                  _loc2_ = _SafeStr_2140[_loc13_] as RoomPlane;
                  if(_loc2_.type == 1 || _loc2_.type == 3)
                  {
                     if(_loc2_ != null && _loc2_.location != null && _loc2_.normal != null)
                     {
                        _loc18_ = Vector3d.dif(_loc9_,_loc2_.location);
                        _loc8_ = Math.abs(Vector3d.scalarProjection(_loc18_,_loc2_.normal));
                        if(_loc8_ < 0.01)
                        {
                           if(_loc2_.leftSide != null && _loc2_.rightSide != null)
                           {
                              _loc5_ = Vector3d.scalarProjection(_loc18_,_loc2_.leftSide);
                              _loc3_ = Vector3d.scalarProjection(_loc18_,_loc2_.rightSide);
                              if(_loc2_.type == 1 || _loc2_.type == 3 && _loc12_ == "hole")
                              {
                                 _loc2_.addBitmapMask(_loc7_,_loc5_,_loc3_);
                              }
                              else if(_loc2_.type == 3)
                              {
                                 if(!_loc2_.canBeVisible)
                                 {
                                    _loc6_ = true;
                                 }
                                 _loc2_.canBeVisible = true;
                                 _loc16_.push(_loc13_);
                              }
                           }
                        }
                     }
                  }
                  _loc13_++;
               }
            }
            _loc11_++;
         }
         _loc15_ = 0;
         while(_loc15_ < _loc14_.length)
         {
            _loc4_ = int(_loc14_[_loc15_]);
            if(_loc16_.indexOf(_loc4_) < 0)
            {
               _loc2_ = _SafeStr_2140[_loc4_] as RoomPlane;
               _loc2_.canBeVisible = false;
               _loc6_ = true;
            }
            _loc15_++;
         }
         if(_loc6_)
         {
            _SafeStr_6819 = [];
            _visiblePlaneSpriteNumbers = [];
         }
      }
      
      public function get planes() : Vector.<IRoomPlane>
      {
         var _loc2_:Vector.<IRoomPlane> = new Vector.<IRoomPlane>(0);
         for each(var _loc1_ in _SafeStr_6819)
         {
            _loc2_.push(_loc1_);
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6091 = "_-AF"
 * @identifier _SafeStr_2140 = "_-4O"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2350 = "_-Pu"
 * @identifier _SafeStr_2438 = "_-G2h"
 * @identifier _SafeStr_2507 = "_-vf"
 * @identifier _SafeStr_2510 = "_-G1J"
 * @identifier _SafeStr_2755 = "_-Z1f"
 * @identifier _SafeStr_6610 = "_-l1S"
 * @identifier _SafeStr_6733 = "_-VR"
 * @identifier _SafeStr_6819 = "_-V1C"
 * @identifier _SafeStr_7055 = "_-Fk"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_7366 = "_-Yb"
 * @identifier _SafeStr_7398 = "_-eC"
 * @identifier _SafeStr_8084 = "_-H19"
 * @identifier _SafeStr_8537 = "_-e1h"
 * @identifier _SafeStr_8747 = "_-9t"
 * @identifier _SafeStr_8749 = "_-Z1D"
 * @identifier _SafeStr_8819 = "_-Mz"
 * @identifier _SafeStr_8997 = "_-n1p"
 * @identifier _SafeStr_9558 = "_-11I"
 * @identifier _SafeStr_9609 = "_-x10"
 * @identifier _SafeStr_10311 = "_-O0"
 * @identifier _SafeStr_10458 = "_-V1F"
 * @identifier _SafeStr_10586 = "_-s1p"
 * @identifier _SafeStr_11005 = "_-lW"
 */
