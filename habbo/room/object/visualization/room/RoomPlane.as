package com.sulake.habbo.room.object.visualization.room
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.utils.memory.SharedBitmapData;
   import com.sulake.habbo.room.object.visualization.room.mask.PlaneMask;
   import com.sulake.habbo.room.object.visualization.room.mask.PlaneMaskManager;
   import com.sulake.habbo.room.object.visualization.room.rasterizer._SafeCls_6255;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.PlaneMaterialCell;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.PlaneMaterialCellColumn;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.PlaneMaterialCellMatrix;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.PlaneVisualizationLayer;
   import com.sulake.habbo.room.object.visualization.room.utils.PlaneBitmapData;
   import com.sulake.habbo.room.object.visualization.room.utils.Randomizer;
   import com.sulake.habbo.utils.Canvas;
   import com.sulake.room.object.visualization.IRoomPlane;
   import com.sulake.room.object.visualization.utils.IGraphicAsset;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomPlane implements IRoomPlane
   {
      
      public static const _SafeStr_10961:int = 0;
      
      public static const _SafeStr_10241:int = 1;
      
      public static const _SafeStr_10180:int = 2;
      
      public static const TYPE_LANDSCAPE:int = 3;
      
      private static var _SafeStr_10040:int = 1;
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9335:int = 0;
      
      private var _origin:Vector3d = null;
      
      private var _SafeStr_2800:Vector3d = null;
      
      private var _SafeStr_2834:Vector3d = null;
      
      private var _SafeStr_2860:Vector3d = null;
      
      private var _normal:Vector3d = null;
      
      private var _secondaryNormals:Array = [];
      
      private var _SafeStr_8749:int = -1;
      
      private var _SafeStr_2391:int = 0;
      
      private var _SafeStr_7417:Boolean = false;
      
      private var _bitmapData:BitmapData = null;
      
      private var _SafeStr_8707:Boolean = true;
      
      private var _offset:Point = null;
      
      private var _relativeDepth:Number = 0;
      
      private var _color:uint = 0;
      
      private var _SafeStr_7662:_SafeCls_6255 = null;
      
      private var _SafeStr_7592:PlaneMaskManager = null;
      
      private var _SafeStr_2485:String = null;
      
      private var _SafeStr_3576:int = 0;
      
      private var _SafeStr_9955:Number = 0;
      
      private var _SafeStr_9544:Number = 0;
      
      private var _SafeStr_9715:Number = 0;
      
      private var _SafeStr_9790:Number = 0;
      
      private var _SafeStr_6824:_SafeCls_58 = null;
      
      private var _SafeStr_6925:PlaneBitmapData = null;
      
      private var _SafeStr_7774:Boolean = false;
      
      private var _SafeStr_6802:Array = [];
      
      private var _SafeStr_6980:Array = [];
      
      private var _SafeStr_6783:Boolean = false;
      
      private var _SafeStr_6609:BitmapData = null;
      
      private var _SafeStr_6724:BitmapData = null;
      
      private var _SafeStr_7858:Array = [];
      
      private var _SafeStr_8550:Array = [];
      
      private var _SafeStr_6746:Vector3d = null;
      
      private var _SafeStr_6721:Vector3d = null;
      
      private var _SafeStr_6661:Vector3d = null;
      
      private var _SafeStr_6708:Vector3d = null;
      
      private var _width:Number = 0;
      
      private var _SafeStr_2160:Number = 0;
      
      private var _SafeStr_7841:Boolean = true;
      
      private var _extraDepth:Number = 0;
      
      private var _SafeStr_9594:Boolean = false;
      
      public function RoomPlane(param1:IVector3d, param2:IVector3d, param3:IVector3d, param4:IVector3d, param5:int, param6:Boolean, param7:Array, param8:int, param9:Number = 0, param10:Number = 0, param11:Number = 0, param12:Number = 0)
      {
         super();
         _SafeStr_9335 = param8;
         _origin = new Vector3d();
         _origin.assign(param1);
         _SafeStr_2800 = new Vector3d();
         _SafeStr_2800.assign(param2);
         _SafeStr_2834 = new Vector3d();
         _SafeStr_2834.assign(param3);
         _SafeStr_2860 = new Vector3d();
         _SafeStr_2860.assign(param4);
         _normal = Vector3d.crossProduct(_SafeStr_2834,_SafeStr_2860);
         if(_normal.length > 0)
         {
            _normal.mul(1 / _normal.length);
         }
         if(param7 != null)
         {
            var _loc14_:int = 0;
            while(0 < param7.length)
            {
               var _loc15_:IVector3d = param7[0] as IVector3d;
               if(_loc15_ != null)
               {
                  var _loc13_:Vector3d = new Vector3d();
                  _loc13_.assign(null);
                  _secondaryNormals.push(null);
               }
               _loc14_++;
            }
         }
         _offset = new Point();
         _SafeStr_2391 = param5;
         _SafeStr_6824 = new _SafeCls_58();
         _SafeStr_6746 = new Vector3d();
         _SafeStr_6721 = new Vector3d();
         _SafeStr_6661 = new Vector3d();
         _SafeStr_6708 = new Vector3d();
         _SafeStr_9955 = param9;
         _SafeStr_9544 = param10;
         _SafeStr_9715 = param11;
         _SafeStr_9790 = param12;
         _SafeStr_7774 = param6;
         _SafeStr_3576 = _SafeStr_10040++;
      }
      
      private static function blend(param1:uint, param2:uint) : uint
      {
         return Canvas.colorize(param2,param1 | 0xFF000000) & 0xFFFFFF;
      }
      
      public function set canBeVisible(param1:Boolean) : void
      {
         if(param1 != _SafeStr_7841)
         {
            if(!_SafeStr_7841)
            {
               resetTextureCache();
            }
            _SafeStr_7841 = param1;
         }
      }
      
      public function get canBeVisible() : Boolean
      {
         return _SafeStr_7841;
      }
      
      public function cloneBitmapData() : BitmapData
      {
         var _loc1_:BitmapData = null;
         if(visible)
         {
            if(_bitmapData != null)
            {
               try
               {
                  _loc1_ = _bitmapData.clone();
               }
               catch(e:Error)
               {
                  return null;
               }
            }
         }
         return _loc1_;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_7417 && _SafeStr_7841;
      }
      
      public function get offset() : Point
      {
         return _offset;
      }
      
      public function get relativeDepth() : Number
      {
         return _relativeDepth + _extraDepth;
      }
      
      public function set extraDepth(param1:Number) : void
      {
         this._extraDepth = param1;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function set color(param1:uint) : void
      {
         _color = param1;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get leftSide() : IVector3d
      {
         return _SafeStr_2834;
      }
      
      public function get rightSide() : IVector3d
      {
         return _SafeStr_2860;
      }
      
      public function get location() : IVector3d
      {
         return _SafeStr_2800;
      }
      
      public function get normal() : IVector3d
      {
         return _normal;
      }
      
      public function get hasTexture() : Boolean
      {
         return _SafeStr_8707;
      }
      
      public function set hasTexture(param1:Boolean) : void
      {
         _SafeStr_8707 = param1;
      }
      
      public function set rasterizer(param1:_SafeCls_6255) : void
      {
         _SafeStr_7662 = param1;
      }
      
      public function set maskManager(param1:PlaneMaskManager) : void
      {
         _SafeStr_7592 = param1;
      }
      
      public function set id(param1:String) : void
      {
         if(param1 != _SafeStr_2485)
         {
            resetTextureCache();
            _SafeStr_2485 = param1;
         }
      }
      
      public function get uniqueId() : int
      {
         return _SafeStr_3576;
      }
      
      public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PlaneBitmapData = null;
         if(_bitmapData != null)
         {
            _bitmapData.dispose();
            _bitmapData = null;
         }
         if(_SafeStr_6824 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_6824.length)
            {
               _loc1_ = _SafeStr_6824.getWithIndex(_loc2_) as PlaneBitmapData;
               if(_loc1_ != null)
               {
                  if(_loc1_.bitmap != null)
                  {
                     _loc1_.bitmap.dispose();
                  }
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_6824.dispose();
            _SafeStr_6824 = null;
         }
         _SafeStr_6925 = null;
         _SafeStr_2800 = null;
         _origin = null;
         _SafeStr_2834 = null;
         _SafeStr_2860 = null;
         _normal = null;
         _SafeStr_7662 = null;
         _SafeStr_6746 = null;
         _SafeStr_6721 = null;
         _SafeStr_6661 = null;
         _SafeStr_6708 = null;
         _SafeStr_6802 = null;
         _SafeStr_6980 = null;
         if(_SafeStr_6609 != null)
         {
            _SafeStr_6609.dispose();
            _SafeStr_6609 = null;
         }
         if(_SafeStr_6724 != null)
         {
            _SafeStr_6724.dispose();
            _SafeStr_6724 = null;
         }
         _disposed = true;
      }
      
      public function copyBitmapData(param1:BitmapData) : BitmapData
      {
         if(visible)
         {
            if(_bitmapData != null && param1 != null)
            {
               if(_bitmapData.width == param1.width && _bitmapData.height == param1.height)
               {
                  param1.copyPixels(_bitmapData,_bitmapData.rect,ZERO_POINT);
                  return param1;
               }
            }
         }
         return null;
      }
      
      private function cacheTexture(param1:String, param2:PlaneBitmapData) : Boolean
      {
         var _loc3_:PlaneBitmapData = _SafeStr_6824.remove(param1) as PlaneBitmapData;
         if(_loc3_ != null)
         {
            if(param2 != null && param2.bitmap != _loc3_.bitmap)
            {
               _loc3_.bitmap.dispose();
            }
            _loc3_.dispose();
         }
         _SafeStr_6925 = param2;
         _SafeStr_6824.add(param1,param2);
         return true;
      }
      
      private function resetTextureCache(param1:BitmapData = null) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PlaneBitmapData = null;
         if(_SafeStr_6824 != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_6824.length)
            {
               _loc2_ = _SafeStr_6824.getWithIndex(_loc3_) as PlaneBitmapData;
               if(_loc2_ != null)
               {
                  if(_loc2_.bitmap != null && _loc2_.bitmap != param1)
                  {
                     _loc2_.bitmap.dispose();
                  }
                  _loc2_.dispose();
               }
               _loc3_++;
            }
            _SafeStr_6824.reset();
         }
         _SafeStr_6925 = null;
      }
      
      private function getTextureIdentifier(param1:Number) : String
      {
         if(_SafeStr_7662 != null)
         {
            return _SafeStr_7662.getTextureIdentifier(param1,normal);
         }
         return String(param1);
      }
      
      private function needsNewTexture(param1:IRoomGeometry, param2:int) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc4_:PlaneBitmapData = _SafeStr_6925;
         if(_loc4_ == null)
         {
            var _loc3_:String = getTextureIdentifier(param1.scale);
            _loc4_ = _SafeStr_6824.getValue(null) as PlaneBitmapData;
         }
         updateMaskChangeStatus();
         if(_SafeStr_7841 && (_loc4_ == null || _loc4_.timeStamp >= 0 && param2 > _loc4_.timeStamp || _SafeStr_6783))
         {
            return true;
         }
         return false;
      }
      
      private function getTexture(param1:IRoomGeometry, param2:int) : BitmapData
      {
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         if(param1 == null)
         {
            return null;
         }
         var _loc7_:PlaneBitmapData = null;
         var _loc3_:String = null;
         if(needsNewTexture(param1,param2))
         {
            _loc8_ = _SafeStr_2834.length * param1.scale;
            _loc9_ = _SafeStr_2860.length * param1.scale;
            var _loc4_:IVector3d = param1.getCoordinatePosition(_normal);
            _loc3_ = getTextureIdentifier(param1.scale);
            if(_SafeStr_6925 != null)
            {
               _loc7_ = _SafeStr_6925;
            }
            else
            {
               _loc7_ = _SafeStr_6824.getValue(_loc3_) as PlaneBitmapData;
            }
            var _loc6_:BitmapData = null;
            if(_loc7_ != null)
            {
               _loc6_ = _loc7_.bitmap;
            }
            if(_SafeStr_7662 != null)
            {
               _loc7_ = _SafeStr_7662.render(null,_SafeStr_2485,_loc8_,_loc9_,param1.scale,null,_SafeStr_8707,_SafeStr_9955,_SafeStr_9544,_SafeStr_9715,_SafeStr_9790,param2);
               if(_loc7_ != null)
               {
               }
            }
            else
            {
               var _loc5_:BitmapData = new BitmapData(_loc8_,_loc9_,true,0xFF000000 | _color);
               _loc7_ = new PlaneBitmapData(null,-1);
            }
            if(_loc7_ != null)
            {
               updateMask(_loc7_.bitmap,param1);
               cacheTexture(_loc3_,_loc7_);
            }
         }
         else if(_SafeStr_6925 != null)
         {
            _loc7_ = _SafeStr_6925;
         }
         else
         {
            _loc3_ = getTextureIdentifier(param1.scale);
            _loc7_ = _SafeStr_6824.getValue(_loc3_) as PlaneBitmapData;
         }
         if(_loc7_ != null)
         {
            _SafeStr_6925 = _loc7_;
            return _loc7_.bitmap;
         }
         return null;
      }
      
      private function resolveMasks(param1:IRoomGeometry) : PlaneDrawingData
      {
         var _loc8_:int = 0;
         if(!_SafeStr_7774)
         {
            return null;
         }
         var _loc7_:RoomPlaneBitmapMask = null;
         var _loc6_:PlaneDrawingData = new PlaneDrawingData();
         _loc8_ = 0;
         while(_loc8_ < _SafeStr_6802.length)
         {
            _loc7_ = _SafeStr_6802[_loc8_] as RoomPlaneBitmapMask;
            if(_loc7_ != null)
            {
               var _loc10_:PlaneMask = _SafeStr_7592.getMask(_loc7_.type);
               if(_loc10_ != null)
               {
                  var _loc5_:String = null.getAssetName(param1.scale);
                  if(_loc5_ != null)
                  {
                     var _loc4_:IVector3d = param1.getCoordinatePosition(_normal);
                     var _loc11_:IGraphicAsset = null.getGraphicAsset(param1.scale,null);
                     if(_loc11_ != null)
                     {
                        var _loc2_:int = _SafeStr_6609.width * (1 - _loc7_.leftSideLoc / _SafeStr_2834.length);
                        var _loc3_:int = _SafeStr_6609.height * (1 - _loc7_.rightSideLoc / _SafeStr_2860.length);
                        var _loc9_:Point = new Point(0 + null.offsetX,0 + null.offsetY);
                        _loc6_.addMask(null,null,null.flipH,null.flipV);
                     }
                  }
               }
            }
            _loc8_++;
         }
         return _loc6_;
      }
      
      private function screenWidth(param1:IRoomGeometry) : int
      {
         var _loc2_:Point = param1.getScreenPoint(new Vector3d(0,0,0));
         var _loc3_:Point = param1.getScreenPoint(new Vector3d(0,1,0));
         return Math.round(_SafeStr_2834.length * Math.abs(_loc2_.x - _loc3_.x));
      }
      
      public function getDrawingDatas(param1:IRoomGeometry) : Array
      {
         var _loc5_:PlaneDrawingData = null;
         var _loc4_:PlaneDrawingData = null;
         var _loc11_:Array = null;
         var _loc10_:PlaneVisualizationLayer = null;
         var _loc7_:int = 0;
         var _loc2_:IVector3d = null;
         var _loc8_:PlaneMaterialCellMatrix = null;
         var _loc3_:Array = null;
         var _loc12_:String = null;
         var _loc13_:Array = [];
         if(_SafeStr_7417)
         {
            _loc5_ = null;
            try
            {
               _loc5_ = resolveMasks(param1);
               _loc11_ = _SafeStr_7662.getLayers(_SafeStr_2485);
               _loc7_ = 0;
               while(_loc7_ < _loc11_.length)
               {
                  _loc10_ = _loc11_[_loc7_] as PlaneVisualizationLayer;
                  if(_loc10_ != null)
                  {
                     if(_SafeStr_8707 && _loc10_.getMaterial() != null)
                     {
                        _loc2_ = param1.getCoordinatePosition(_normal);
                        _loc8_ = _loc10_.getMaterial().getMaterialCellMatrix(_loc2_);
                        _loc4_ = new PlaneDrawingData(_loc5_,blend(_color,_loc10_.getColor()),_loc8_.isBottomAligned());
                        Randomizer.setSeed(_SafeStr_9335);
                        for each(var _loc6_ in _loc8_.getColumns(screenWidth(param1)))
                        {
                           _loc3_ = [];
                           for each(var _loc9_ in _loc6_.getCells())
                           {
                              _loc12_ = _loc9_.getAssetName(_loc2_);
                              if(_loc12_ != null)
                              {
                                 _loc3_.push(_loc12_);
                              }
                           }
                           if(_loc3_.length > 0)
                           {
                              if(!_loc6_.isRepeated())
                              {
                                 _loc3_.push("");
                              }
                              _loc4_.addAssetColumn(_loc3_);
                           }
                        }
                        if(_loc4_.assetNameColumns.length > 0)
                        {
                           _loc13_.push(_loc4_);
                        }
                     }
                     else
                     {
                        _loc4_ = new PlaneDrawingData(_loc5_,blend(_color,_loc10_.getColor()));
                        _loc13_.push(_loc4_);
                     }
                  }
                  _loc7_++;
               }
            }
            catch(e:Error)
            {
               _SafeCls_48.log("Error in getting RoomPlane drawing data.",e);
            }
            if(_loc13_.length == 0)
            {
               _loc13_.push(new PlaneDrawingData(_loc5_,_color));
            }
         }
         return _loc13_;
      }
      
      private function addOutlines(param1:PlaneBitmapData) : void
      {
      }
      
      public function update(param1:IRoomGeometry, param2:int) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:BitmapData = null;
         if(param1 == null || _disposed)
         {
            return false;
         }
         var _loc9_:Boolean = false;
         if(_SafeStr_8749 != param1.updateId)
         {
            _loc9_ = true;
         }
         if(!_loc9_ || !_SafeStr_7841)
         {
            if(!visible)
            {
               return false;
            }
         }
         if(_loc9_)
         {
            _SafeStr_6925 = null;
            _loc3_ = 0;
            _loc3_ = Vector3d.cosAngle(param1.directionAxis,normal);
            if(_loc3_ > -0.001)
            {
               if(_SafeStr_7417)
               {
                  _SafeStr_7417 = false;
                  return true;
               }
               return false;
            }
            var _loc8_:int = 0;
            while(0 < _secondaryNormals.length)
            {
               _loc3_ = Vector3d.cosAngle(param1.directionAxis,_secondaryNormals[0]);
               if(_loc3_ > -0.001)
               {
                  if(_SafeStr_7417)
                  {
                     _SafeStr_7417 = false;
                     return true;
                  }
                  return false;
               }
               _loc8_++;
            }
            updateCorners(param1);
            var _loc4_:IVector3d = param1.getScreenPosition(_origin);
            _loc5_ = Number(_loc4_.z);
            _loc6_ = Math.max(_SafeStr_6746.z,_SafeStr_6721.z,_SafeStr_6661.z,_SafeStr_6708.z) - _loc5_;
            if(_SafeStr_2391 == 2)
            {
               _loc6_ -= (_SafeStr_2800.z + Math.min(0,_SafeStr_2834.z,_SafeStr_2860.z)) * 8;
            }
            if(_SafeStr_2391 == 3)
            {
               _loc6_ += 0.02;
            }
            _relativeDepth = _loc6_;
            _SafeStr_7417 = true;
            _SafeStr_8749 = param1.updateId;
         }
         if(_loc9_ || needsNewTexture(param1,param2))
         {
            if(_bitmapData == null || _width != _bitmapData.width || _SafeStr_2160 != _bitmapData.height)
            {
               if(_bitmapData != null)
               {
                  _bitmapData.dispose();
                  _bitmapData = null;
                  if(_width < 1 || _SafeStr_2160 < 1)
                  {
                     return true;
                  }
               }
               else if(_width < 1 || _SafeStr_2160 < 1)
               {
                  return false;
               }
               try
               {
                  _bitmapData = new SharedBitmapData(_width,_SafeStr_2160,true,16777215,false);
               }
               catch(e:Error)
               {
                  _bitmapData = null;
                  dispose();
               }
               if(_bitmapData == null)
               {
                  return false;
               }
               _bitmapData.lock();
            }
            else
            {
               _bitmapData.lock();
               _bitmapData.fillRect(_bitmapData.rect,16777215);
            }
            Randomizer.setSeed(_SafeStr_9335);
            _loc7_ = getTexture(param1,param2);
            if(_loc7_ != null)
            {
               renderTexture(param1,_loc7_);
               _bitmapData.unlock();
               return _loc7_ || _loc9_;
            }
            dispose();
            return false;
         }
         return false;
      }
      
      private function updateCorners(param1:IRoomGeometry) : void
      {
         _SafeStr_6746.assign(param1.getScreenPosition(_SafeStr_2800));
         _SafeStr_6721.assign(param1.getScreenPosition(Vector3d.sum(_SafeStr_2800,_SafeStr_2860)));
         _SafeStr_6661.assign(param1.getScreenPosition(Vector3d.sum(Vector3d.sum(_SafeStr_2800,_SafeStr_2834),_SafeStr_2860)));
         _SafeStr_6708.assign(param1.getScreenPosition(Vector3d.sum(_SafeStr_2800,_SafeStr_2834)));
         _offset = param1.getScreenPoint(_origin);
         _SafeStr_6746.x = Math.round(_SafeStr_6746.x);
         _SafeStr_6746.y = Math.round(_SafeStr_6746.y);
         _SafeStr_6721.x = Math.round(_SafeStr_6721.x);
         _SafeStr_6721.y = Math.round(_SafeStr_6721.y);
         _SafeStr_6661.x = Math.round(_SafeStr_6661.x);
         _SafeStr_6661.y = Math.round(_SafeStr_6661.y);
         _SafeStr_6708.x = Math.round(_SafeStr_6708.x);
         _SafeStr_6708.y = Math.round(_SafeStr_6708.y);
         _offset.x = Math.round(_offset.x);
         _offset.y = Math.round(_offset.y);
         var _loc3_:Number = Math.min(_SafeStr_6746.x,_SafeStr_6721.x,_SafeStr_6661.x,_SafeStr_6708.x);
         var _loc5_:Number = Math.max(_SafeStr_6746.x,_SafeStr_6721.x,_SafeStr_6661.x,_SafeStr_6708.x);
         var _loc2_:Number = Math.min(_SafeStr_6746.y,_SafeStr_6721.y,_SafeStr_6661.y,_SafeStr_6708.y);
         var _loc4_:Number = Math.max(_SafeStr_6746.y,_SafeStr_6721.y,_SafeStr_6661.y,_SafeStr_6708.y);
         _loc5_ -= _loc3_;
         _offset.x -= _loc3_;
         _SafeStr_6746.x -= _loc3_;
         _SafeStr_6721.x -= _loc3_;
         _SafeStr_6661.x -= _loc3_;
         _SafeStr_6708.x -= _loc3_;
         _loc4_ -= _loc2_;
         _offset.y -= _loc2_;
         _SafeStr_6746.y -= _loc2_;
         _SafeStr_6721.y -= _loc2_;
         _SafeStr_6661.y -= _loc2_;
         _SafeStr_6708.y -= _loc2_;
         _width = _loc5_;
         _SafeStr_2160 = _loc4_;
      }
      
      private function renderTexture(param1:IRoomGeometry, param2:BitmapData) : void
      {
         if(_SafeStr_6746 == null || _SafeStr_6721 == null || _SafeStr_6661 == null || _SafeStr_6708 == null || param2 == null || _bitmapData == null)
         {
            return;
         }
         var _loc8_:Number = _SafeStr_6708.x - _SafeStr_6661.x;
         var _loc10_:Number = _SafeStr_6708.y - _SafeStr_6661.y;
         var _loc4_:Number = _SafeStr_6721.x - _SafeStr_6661.x;
         var _loc3_:Number = _SafeStr_6721.y - _SafeStr_6661.y;
         if(_SafeStr_2391 == 1 || _SafeStr_2391 == 3)
         {
            if(Math.abs(_loc4_ - param2.width) <= 1)
            {
               _loc4_ = param2.width;
            }
            if(Math.abs(_loc3_ - param2.width) <= 1)
            {
               _loc3_ = param2.width;
            }
            if(Math.abs(_loc8_ - param2.height) <= 1)
            {
               _loc8_ = param2.height;
            }
            if(Math.abs(_loc10_ - param2.height) <= 1)
            {
               _loc10_ = param2.height;
            }
         }
         var _loc5_:Number = _loc4_ / param2.width;
         var _loc6_:Number = _loc3_ / param2.width;
         var _loc7_:Number = _loc8_ / param2.height;
         var _loc9_:Number = _loc10_ / param2.height;
         var _loc11_:Matrix = new Matrix();
         _loc11_.a = _loc5_;
         _loc11_.b = _loc6_;
         _loc11_.c = _loc7_;
         _loc11_.d = _loc9_;
         _loc11_.translate(_SafeStr_6661.x,_SafeStr_6661.y);
         draw(param2,_loc11_);
      }
      
      private function draw(param1:BitmapData, param2:Matrix) : void
      {
         var _loc4_:int = 0;
         var _loc7_:* = 0;
         var _loc3_:Number = NaN;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         if(_bitmapData != null)
         {
            if(param2.a == 1 && param2.d == 1 && param2.c == 0 && param2.b != 0 && Math.abs(param2.b) <= 1 && (_SafeStr_2391 == 1 || _SafeStr_2391 == 3))
            {
               _loc4_ = 0;
               _loc7_ = 0;
               _loc3_ = 0;
               _loc6_ = 0;
               if(param2.b > 0)
               {
                  param2.ty++;
               }
               _loc5_ = 0;
               while(_loc4_ < param1.width)
               {
                  _loc3_ = ++_loc3_ + Math.abs(param2.b);
                  if(_loc3_ >= 1)
                  {
                     _bitmapData.copyPixels(param1,new Rectangle(_loc7_ + _loc6_,0,_loc4_ - _loc7_,param1.height),new Point(param2.tx + _loc7_,param2.ty + _loc5_),null,null,true);
                     _loc7_ = _loc4_;
                     if(param2.b > 0)
                     {
                        _loc5_++;
                     }
                     else
                     {
                        _loc5_--;
                     }
                     _loc3_ = 0;
                  }
               }
               if(_loc3_ > 0)
               {
                  _bitmapData.copyPixels(param1,new Rectangle(_loc7_,0,_loc4_ - _loc7_,param1.height),new Point(param2.tx + _loc7_,param2.ty + _loc5_),null,null,true);
               }
               return;
            }
            _bitmapData.draw(param1,param2,null,null,null,false);
         }
      }
      
      public function resetBitmapMasks() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_7774)
         {
            if(_SafeStr_6802.length == 0)
            {
               return;
            }
            _SafeStr_6783 = true;
            _SafeStr_6802 = [];
         }
      }
      
      public function addBitmapMask(param1:String, param2:Number, param3:Number) : Boolean
      {
         var _loc5_:RoomPlaneBitmapMask = null;
         var _loc4_:int = 0;
         if(_SafeStr_7774)
         {
            _loc5_ = null;
            _loc4_ = 0;
            while(_loc4_ < _SafeStr_6802.length)
            {
               _loc5_ = _SafeStr_6802[_loc4_] as RoomPlaneBitmapMask;
               if(_loc5_ != null)
               {
                  if(_loc5_.type == param1 && _loc5_.leftSideLoc == param2 && _loc5_.rightSideLoc == param3)
                  {
                     return false;
                  }
               }
               _loc4_++;
            }
            _loc5_ = new RoomPlaneBitmapMask(param1,param2,param3);
            _SafeStr_6802.push(_loc5_);
            _SafeStr_6783 = true;
            return true;
         }
         return false;
      }
      
      public function resetRectangleMasks() : void
      {
         if(_SafeStr_7774)
         {
            if(_SafeStr_6980.length == 0)
            {
               return;
            }
            _SafeStr_6783 = true;
            _SafeStr_6980 = [];
         }
      }
      
      public function addRectangleMask(param1:Number, param2:Number, param3:Number, param4:Number) : Boolean
      {
         var _loc6_:RoomPlaneRectangleMask = null;
         var _loc5_:int = 0;
         if(_SafeStr_7774)
         {
            _loc6_ = null;
            _loc5_ = 0;
            while(_loc5_ < _SafeStr_6980.length)
            {
               _loc6_ = _SafeStr_6980[_loc5_] as RoomPlaneRectangleMask;
               if(_loc6_ != null)
               {
                  if(_loc6_.leftSideLoc == param1 && _loc6_.rightSideLoc == param2 && _loc6_.leftSideLength == param3 && _loc6_.rightSideLength == param4)
                  {
                     return false;
                  }
               }
               _loc5_++;
            }
            _loc6_ = new RoomPlaneRectangleMask(param1,param2,param3,param4);
            _SafeStr_6980.push(_loc6_);
            _SafeStr_6783 = true;
            return true;
         }
         return false;
      }
      
      private function updateMaskChangeStatus() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:RoomPlaneBitmapMask = null;
         if(!_SafeStr_6783)
         {
            return;
         }
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Boolean = true;
         var _loc7_:RoomPlaneBitmapMask = null;
         if(_SafeStr_6802.length == _SafeStr_7858.length)
         {
            _loc4_;
            while(_loc4_ < _SafeStr_6802.length)
            {
               _loc7_ = _SafeStr_6802[_loc4_] as RoomPlaneBitmapMask;
               if(_loc7_ != null)
               {
                  _loc2_ = false;
                  _loc6_;
                  while(_loc6_ < _SafeStr_7858.length)
                  {
                     _loc3_ = _SafeStr_7858[_loc6_] as RoomPlaneBitmapMask;
                     if(_loc3_ != null)
                     {
                        if(_loc3_.type == _loc7_.type && _loc3_.leftSideLoc == _loc7_.leftSideLoc && _loc3_.rightSideLoc == _loc7_.rightSideLoc)
                        {
                           _loc2_ = true;
                           break;
                        }
                     }
                     _loc6_++;
                  }
                  if(!_loc2_)
                  {
                     _loc5_ = false;
                     break;
                  }
               }
               _loc4_++;
            }
         }
         else
         {
            _loc5_ = false;
         }
         if(_SafeStr_6980.length > _SafeStr_8550.length)
         {
            _loc5_ = false;
         }
         if(_loc5_)
         {
            _SafeStr_6783 = false;
         }
      }
      
      private function updateMask(param1:BitmapData, param2:IRoomGeometry) : void
      {
         if(!_SafeStr_7774 || _SafeStr_6802.length == 0 && _SafeStr_6980.length == 0 && !_SafeStr_6783 || _SafeStr_7592 == null)
         {
            return;
         }
         if(param1 == null || param2 == null)
         {
            return;
         }
         updateMaskChangeStatus();
         var _loc12_:Number = param1.width;
         var _loc14_:Number = param1.height;
         if(_SafeStr_6609 == null || _SafeStr_6609.width != _loc12_ || _SafeStr_6609.height != _loc14_)
         {
            if(_SafeStr_6609 != null)
            {
               _SafeStr_6609.dispose();
               _SafeStr_6609 = null;
            }
            try
            {
               _SafeStr_6609 = new BitmapData(_loc12_,_loc14_,true,16777215);
            }
            catch(e:Error)
            {
               _SafeStr_6609 = null;
               return;
            }
            _SafeStr_6783 = true;
         }
         if(_SafeStr_6783)
         {
            _SafeStr_7858 = [];
            _SafeStr_8550 = [];
            if(_SafeStr_6609 != null)
            {
               _SafeStr_6609.fillRect(_SafeStr_6609.rect,16777215);
            }
            resetTextureCache(param1);
            var _loc3_:IVector3d = param2.getCoordinatePosition(_normal);
            var _loc10_:int = 0;
            var _loc11_:int = 0;
            var _loc5_:int = 0;
            while(0 < _SafeStr_6802.length)
            {
               var _loc13_:RoomPlaneBitmapMask = _SafeStr_6802[0] as RoomPlaneBitmapMask;
               if(_loc13_ != null)
               {
                  _loc10_ = _SafeStr_6609.width - _SafeStr_6609.width * null.leftSideLoc / _SafeStr_2834.length;
                  _loc11_ = _SafeStr_6609.height - _SafeStr_6609.height * null.rightSideLoc / _SafeStr_2860.length;
                  var _loc7_:String = null.type;
                  _SafeStr_7592.updateMask(_SafeStr_6609,null,param2.scale,null,0,0);
                  _SafeStr_7858.push(new RoomPlaneBitmapMask(null,null.leftSideLoc,null.rightSideLoc));
               }
               _loc5_++;
            }
            var _loc6_:int = 0;
            while(0 < _SafeStr_6980.length)
            {
               var _loc4_:RoomPlaneRectangleMask = _SafeStr_6980[0] as RoomPlaneRectangleMask;
               if(_loc4_ != null)
               {
                  _loc10_ = _SafeStr_6609.width - _SafeStr_6609.width * null.leftSideLoc / _SafeStr_2834.length;
                  _loc11_ = _SafeStr_6609.height - _SafeStr_6609.height * null.rightSideLoc / _SafeStr_2860.length;
                  var _loc9_:int = _SafeStr_6609.width * null.leftSideLength / _SafeStr_2834.length;
                  var _loc8_:int = _SafeStr_6609.height * null.rightSideLength / _SafeStr_2860.length;
                  _SafeStr_6609.fillRect(new Rectangle(0 - 0,0 - 0,0,0),4278190080);
                  _SafeStr_8550.push(new RoomPlaneRectangleMask(null.leftSideLength,null.rightSideLoc,null.leftSideLength,null.rightSideLength));
               }
               _loc6_++;
            }
            _SafeStr_6783 = false;
         }
         combineTextureMask(param1,_SafeStr_6609);
      }
      
      private function combineTextureMask(param1:BitmapData, param2:BitmapData) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         if(_SafeStr_6724 != null && (_SafeStr_6724.width != param1.width || _SafeStr_6724.height != param1.height))
         {
            _SafeStr_6724.dispose();
            _SafeStr_6724 = null;
         }
         if(_SafeStr_6724 == null)
         {
            try
            {
               _SafeStr_6724 = new BitmapData(param1.width,param1.height,true,4294967295);
            }
            catch(e:Error)
            {
               if(_SafeStr_6724)
               {
                  _SafeStr_6724.dispose();
               }
               _SafeStr_6724 = null;
               return;
            }
         }
         _SafeStr_6724.copyChannel(param1,param1.rect,ZERO_POINT,8,1);
         _SafeStr_6724.draw(param2,null,null,"darken");
         param1.copyChannel(_SafeStr_6724,_SafeStr_6724.rect,ZERO_POINT,1,8);
      }
      
      public function get isHighlighter() : Boolean
      {
         return _SafeStr_9594;
      }
      
      public function set isHighlighter(param1:Boolean) : void
      {
         _SafeStr_9594 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6255 = "_-vH"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2800 = "_-n1N"
 * @identifier _SafeStr_2834 = "_-i1C"
 * @identifier _SafeStr_2860 = "_-j1B"
 * @identifier _SafeStr_3576 = "_-dc"
 * @identifier _SafeStr_6609 = "_-M21"
 * @identifier _SafeStr_6661 = "_-Yy"
 * @identifier _SafeStr_6708 = "_-uY"
 * @identifier _SafeStr_6721 = "_-z1b"
 * @identifier _SafeStr_6724 = "_-k1F"
 * @identifier _SafeStr_6746 = "_-rD"
 * @identifier _SafeStr_6783 = "_-G1U"
 * @identifier _SafeStr_6802 = "_-i1T"
 * @identifier _SafeStr_6824 = "_-L1r"
 * @identifier _SafeStr_6925 = "_-41E"
 * @identifier _SafeStr_6980 = "_-k1l"
 * @identifier _SafeStr_7417 = "_-A14"
 * @identifier _SafeStr_7592 = "_-01k"
 * @identifier _SafeStr_7662 = "_-42O"
 * @identifier _SafeStr_7774 = "_-V1v"
 * @identifier _SafeStr_7841 = "_-02o"
 * @identifier _SafeStr_7858 = "_-iM"
 * @identifier _SafeStr_8550 = "_-I1e"
 * @identifier _SafeStr_8707 = "_-22l"
 * @identifier _SafeStr_8749 = "_-Z1D"
 * @identifier _SafeStr_9335 = "_-N2s"
 * @identifier _SafeStr_9544 = "_-u1Q"
 * @identifier _SafeStr_9594 = "_-t1L"
 * @identifier _SafeStr_9715 = "_-4j"
 * @identifier _SafeStr_9790 = "_-g1Y"
 * @identifier _SafeStr_9955 = "_-B1G"
 * @identifier _SafeStr_10040 = "_-01f"
 * @identifier _SafeStr_10180 = "_-O2F"
 * @identifier _SafeStr_10241 = "_-zL"
 * @identifier _SafeStr_10961 = "_-41Y"
 */
