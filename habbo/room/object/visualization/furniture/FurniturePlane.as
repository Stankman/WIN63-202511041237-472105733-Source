package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class FurniturePlane
   {
      
      private var _SafeStr_8749:int = -1;
      
      private var _SafeStr_8537:Number = 0;
      
      private var _SafeStr_9558:Number = 0;
      
      private var _SafeStr_9609:Number = 0;
      
      private var _SafeStr_8747:Number = 0;
      
      private var _origin:Vector3d = null;
      
      private var _SafeStr_2800:Vector3d = null;
      
      private var _SafeStr_2834:Vector3d = null;
      
      private var _SafeStr_2860:Vector3d = null;
      
      private var _SafeStr_7583:Vector3d = null;
      
      private var _SafeStr_7706:Vector3d = null;
      
      private var _normal:Vector3d = null;
      
      private var _SafeStr_7417:Boolean = true;
      
      private var _bitmapData:BitmapData = null;
      
      private var _SafeStr_6824:_SafeCls_58 = null;
      
      private var _offset:Point = null;
      
      private var _relativeDepth:Number = 0;
      
      private var _color:uint = 0;
      
      private var _SafeStr_9954:Boolean = false;
      
      private var _SafeStr_2485:String = null;
      
      private var _SafeStr_6746:Vector3d = null;
      
      private var _SafeStr_6721:Vector3d = null;
      
      private var _SafeStr_6661:Vector3d = null;
      
      private var _SafeStr_6708:Vector3d = null;
      
      private var _width:Number = 0;
      
      private var _SafeStr_2160:Number = 0;
      
      public function FurniturePlane(param1:IVector3d, param2:IVector3d, param3:IVector3d)
      {
         super();
         _origin = new Vector3d();
         _SafeStr_2800 = new Vector3d();
         _SafeStr_2800.assign(param1);
         _SafeStr_2834 = new Vector3d();
         _SafeStr_2834.assign(param2);
         _SafeStr_2860 = new Vector3d();
         _SafeStr_2860.assign(param3);
         _SafeStr_7583 = new Vector3d();
         _SafeStr_7583.assign(param2);
         _SafeStr_7706 = new Vector3d();
         _SafeStr_7706.assign(param3);
         _normal = Vector3d.crossProduct(_SafeStr_2834,_SafeStr_2860);
         if(_normal.length > 0)
         {
            _normal.mul(1 / _normal.length);
         }
         _offset = new Point();
         _SafeStr_6746 = new Vector3d();
         _SafeStr_6721 = new Vector3d();
         _SafeStr_6661 = new Vector3d();
         _SafeStr_6708 = new Vector3d();
         _SafeStr_6824 = new _SafeCls_58();
      }
      
      public function get bitmapData() : BitmapData
      {
         if(_SafeStr_7417)
         {
            if(_bitmapData != null)
            {
               return _bitmapData.clone();
            }
         }
         return null;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_7417;
      }
      
      public function get offset() : Point
      {
         return _offset;
      }
      
      public function get relativeDepth() : Number
      {
         return _relativeDepth;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function set color(param1:uint) : void
      {
         _color = param1;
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
      
      public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BitmapData = null;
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
               _loc1_ = _SafeStr_6824.getWithIndex(_loc2_) as BitmapData;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_6824.dispose();
            _SafeStr_6824 = null;
         }
         _origin = null;
         _SafeStr_2800 = null;
         _SafeStr_2834 = null;
         _SafeStr_2860 = null;
         _SafeStr_7583 = null;
         _SafeStr_7706 = null;
         _normal = null;
         _SafeStr_6746 = null;
         _SafeStr_6721 = null;
         _SafeStr_6661 = null;
         _SafeStr_6708 = null;
      }
      
      public function setRotation(param1:Boolean) : void
      {
         if(param1 != _SafeStr_9954)
         {
            if(!param1)
            {
               _SafeStr_2834.assign(_SafeStr_7583);
               _SafeStr_2860.assign(_SafeStr_7706);
            }
            else
            {
               _SafeStr_2834.assign(_SafeStr_7583);
               _SafeStr_2834.mul(_SafeStr_7706.length / _SafeStr_7583.length);
               _SafeStr_2860.assign(_SafeStr_7706);
               _SafeStr_2860.mul(_SafeStr_7583.length / _SafeStr_7706.length);
            }
            _SafeStr_8749 = -1;
            _SafeStr_8537 -= 1;
            _SafeStr_9954 = param1;
            resetTextureCache();
         }
      }
      
      private function cacheTexture(param1:String, param2:BitmapData) : Boolean
      {
         var _loc3_:BitmapData = _SafeStr_6824.remove(param1) as BitmapData;
         if(_loc3_ != null && param2 != _loc3_)
         {
            _loc3_.dispose();
         }
         _SafeStr_6824.add(param1,param2);
         return true;
      }
      
      private function resetTextureCache() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BitmapData = null;
         if(_SafeStr_6824 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_6824.length)
            {
               _loc1_ = _SafeStr_6824.getWithIndex(_loc2_) as BitmapData;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_6824.reset();
         }
      }
      
      private function getTextureIdentifier(param1:IRoomGeometry) : String
      {
         if(param1 == null)
         {
            return null;
         }
         return String(param1.scale);
      }
      
      private function needsNewTexture(param1:IRoomGeometry) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:String = getTextureIdentifier(param1);
         var _loc3_:BitmapData = _SafeStr_6824.getValue(_loc2_) as BitmapData;
         if(_width > 0 && _SafeStr_2160 > 0)
         {
            if(_loc3_ == null)
            {
               return true;
            }
         }
         return false;
      }
      
      private function getTexture(param1:IRoomGeometry, param2:int) : BitmapData
      {
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(param1 == null)
         {
            return null;
         }
         var _loc3_:String = getTextureIdentifier(param1);
         var _loc5_:BitmapData = null;
         if(needsNewTexture(param1))
         {
            _loc6_ = _SafeStr_2834.length * param1.scale;
            _loc7_ = _SafeStr_2860.length * param1.scale;
            if(_loc6_ < 1)
            {
               _loc6_ = 1;
            }
            if(_loc7_ < 1)
            {
               _loc7_ = 1;
            }
            var _loc4_:IVector3d = param1.getCoordinatePosition(_normal);
            _loc5_ = _SafeStr_6824.getValue(_loc3_) as BitmapData;
            if(_loc5_ == null)
            {
               _loc5_ = new BitmapData(_loc6_,_loc7_,true,0xFF000000 | _color);
               if(_loc5_ != null)
               {
                  cacheTexture(_loc3_,_loc5_);
               }
            }
         }
         else
         {
            _loc5_ = _SafeStr_6824.getValue(_loc3_) as BitmapData;
         }
         if(_loc5_ != null)
         {
            return _loc5_;
         }
         return null;
      }
      
      public function update(param1:IRoomGeometry, param2:int) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:BitmapData = null;
         if(param1 == null || _SafeStr_2800 == null && _origin != null || _SafeStr_2834 == null || _SafeStr_2860 == null || _normal == null)
         {
            return false;
         }
         if(param1.updateId != _SafeStr_8749)
         {
            _SafeStr_8749 = param1.updateId;
            var _loc6_:IVector3d = param1.direction;
            if(_loc6_ != null && (null.x != _SafeStr_8537 || null.y != _SafeStr_9558 || null.z != _SafeStr_9609 || param1.scale != _SafeStr_8747))
            {
               _SafeStr_8537 = null.x;
               _SafeStr_9558 = null.y;
               _SafeStr_9609 = null.z;
               _SafeStr_8747 = param1.scale;
               var _loc9_:Boolean = true;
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
               updateCorners(param1);
               var _loc4_:IVector3d = param1.getScreenPosition(_origin);
               _loc5_ = Number(_loc4_.z);
               _relativeDepth = _loc7_ = Math.max(_SafeStr_6746.z - _loc5_,_SafeStr_6721.z - _loc5_,_SafeStr_6661.z - _loc5_,_SafeStr_6708.z - _loc5_);
               _SafeStr_7417 = true;
            }
         }
         if(needsNewTexture(param1))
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
               _bitmapData = new BitmapData(_width,_SafeStr_2160,true,16777215);
               _bitmapData.lock();
            }
            else
            {
               _bitmapData.lock();
               _bitmapData.fillRect(_bitmapData.rect,16777215);
            }
            _loc8_ = getTexture(param1,param2);
            if(_loc8_ != null)
            {
               renderTexture(param1,_loc8_);
            }
            _bitmapData.unlock();
            return true;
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
            if(param2.a == 1 && param2.d == 1 && param2.c == 0 && param2.b != 0 && Math.abs(param2.b) <= 1)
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2800 = "_-n1N"
 * @identifier _SafeStr_2834 = "_-i1C"
 * @identifier _SafeStr_2860 = "_-j1B"
 * @identifier _SafeStr_6661 = "_-Yy"
 * @identifier _SafeStr_6708 = "_-uY"
 * @identifier _SafeStr_6721 = "_-z1b"
 * @identifier _SafeStr_6746 = "_-rD"
 * @identifier _SafeStr_6824 = "_-L1r"
 * @identifier _SafeStr_7417 = "_-A14"
 * @identifier _SafeStr_7583 = "_-D2W"
 * @identifier _SafeStr_7706 = "_-vr"
 * @identifier _SafeStr_8537 = "_-e1h"
 * @identifier _SafeStr_8747 = "_-9t"
 * @identifier _SafeStr_8749 = "_-Z1D"
 * @identifier _SafeStr_9558 = "_-11I"
 * @identifier _SafeStr_9609 = "_-x10"
 * @identifier _SafeStr_9954 = "_-BO"
 */
