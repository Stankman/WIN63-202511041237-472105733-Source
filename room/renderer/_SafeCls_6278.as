package com.sulake.room.renderer
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.data.RoomObjectSpriteData;
   import com.sulake.room.events.RoomSpriteMouseEvent;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.enum.RoomObjectSpriteType;
   import com.sulake.room.object.logic.IRoomObjectMouseHandler;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectSpriteVisualization;
   import com.sulake.room.renderer.cache._SafeCls_6448;
   import com.sulake.room.renderer.cache._SafeCls_6363;
   import com.sulake.room.renderer.cache._SafeCls_6358;
   import com.sulake.room.renderer.cache._SafeCls_6468;
   import com.sulake.room.renderer.cache._SafeCls_6320;
   import com.sulake.room.renderer.utils._SafeCls_6341;
   import com.sulake.room.renderer.utils._SafeCls_6359;
   import com.sulake.room.renderer.utils._SafeCls_6376;
   import com.sulake.room.renderer.utils._SafeCls_6456;
   import com.sulake.room.utils.*;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6278 implements IRoomRenderingCanvas
   {
      
      private static const SKIP_FRAME_COUNT_FOR_UPDATE_INTERVAL:int = 50;
      
      private static const FRAME_COUNT_FOR_UPDATE_INTERVAL:int = 50;
      
      private static const SLOW_FRAME_UPDATE_INTERVAL:Number = 60;
      
      private static const FAST_FRAME_UPDATE_INTERVAL:Number = 50;
      
      private static const MAXIMUM_VALID_FRAME_UPDATE_INTERVAL:int = 1000;
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _container:_SafeCls_6066;
      
      private var _geometry:RoomGeometry;
      
      private var _bgColor:int = 0;
      
      private var _SafeStr_6674:Sprite;
      
      private var _SafeStr_6722:Sprite;
      
      private var _display:Sprite;
      
      private var _SafeStr_7486:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7470:Point = new Point();
      
      private var _bitmapDataCache:_SafeCls_6448;
      
      private var _roomObjectCache:_SafeCls_6468;
      
      private var _SafeStr_7230:Array = [];
      
      private var _SafeStr_7386:Array = [];
      
      private var _SafeStr_8641:IRoomRenderingCanvasMouseListener = null;
      
      private var _SafeStr_2485:int;
      
      private var _eventCache:_SafeCls_58 = null;
      
      private var _SafeStr_9330:int = 0;
      
      private var _SafeStr_7400:int;
      
      private var _SafeStr_7548:int;
      
      private var _SafeStr_6875:int;
      
      private var _SafeStr_6886:int;
      
      private var _SafeStr_9810:int;
      
      private var _SafeStr_9545:int;
      
      private var _SafeStr_8656:int = -1;
      
      private var _SafeStr_9867:Number = -10000000;
      
      private var _SafeStr_10050:Number = -10000000;
      
      private var _SafeStr_8070:int = 0;
      
      private var _SafeStr_9181:Boolean = false;
      
      private var _SafeStr_7774:Boolean = false;
      
      private var _SafeStr_7217:ColorTransform;
      
      private var _SafeStr_7384:Matrix;
      
      private var _SafeStr_7153:Number = 0;
      
      private var _SafeStr_7612:int = 0;
      
      private var _runningSlow:Boolean = false;
      
      private var _skipObjectUpdate:Boolean = false;
      
      private var _SafeStr_8223:int = 0;
      
      private var _SafeStr_10225:Boolean = false;
      
      private var _SafeStr_9888:Array = [];
      
      private var _SafeStr_7813:int = 0;
      
      private var _SafeStr_8143:Number = 0;
      
      private var _SafeStr_10101:int = 0;
      
      private var _SafeStr_8434:int = 0;
      
      private var _SafeStr_3537:Number = 1;
      
      private var _SafeStr_7562:Boolean;
      
      private var _SafeStr_9497:Boolean;
      
      private var _SafeStr_6969:TextField = new TextField();
      
      private var _SafeStr_6830:TextField = new TextField();
      
      public function _SafeCls_6278(param1:_SafeCls_6066, param2:int, param3:int, param4:int, param5:int)
      {
         super();
         _container = param1;
         _SafeStr_2485 = param2;
         _SafeStr_6674 = new Sprite();
         _SafeStr_6674.mouseEnabled = false;
         _display = new Sprite();
         _display.name = "canvas";
         _display.mouseEnabled = false;
         _SafeStr_6674.addChild(_display);
         _display.mouseEnabled = true;
         _display.doubleClickEnabled = true;
         _display.addEventListener("click",clickHandler);
         _display.addEventListener("doubleClick",clickHandler);
         var _loc7_:TextFormat = new TextFormat();
         _loc7_.color = 16733440;
         _loc7_.font = "Verdana";
         _loc7_.size = 9;
         _loc7_.align = "right";
         _SafeStr_6969.defaultTextFormat = _loc7_;
         _SafeStr_6969.background = true;
         _SafeStr_6969.backgroundColor = 0;
         _SafeStr_6969.multiline = true;
         _SafeStr_6969.width = 100;
         _SafeStr_6969.height = 60;
         _SafeStr_6830.defaultTextFormat = _loc7_;
         _SafeStr_6830.background = false;
         _SafeStr_6830.backgroundColor = 0;
         _SafeStr_6830.multiline = true;
         _SafeStr_6830.width = 100;
         _SafeStr_6830.height = 60;
         if(!_SafeStr_7774)
         {
            _SafeStr_6674.addChild(_SafeStr_6830);
         }
         _geometry = new RoomGeometry(param5,new Vector3d(-135,30,0),new Vector3d(11,11,5),new Vector3d(-135,0.5,0));
         _bitmapDataCache = new _SafeCls_6448(16,32,1);
         var _loc6_:String = null;
         if(_container != null)
         {
            _loc6_ = _container.roomObjectVariableAccurateZ;
         }
         _eventCache = new _SafeCls_58();
         _roomObjectCache = new _SafeCls_6468(_loc6_);
         _SafeStr_7217 = new ColorTransform();
         _SafeStr_7384 = new Matrix();
         initialize(param3,param4);
      }
      
      protected function get container() : _SafeCls_6066
      {
         return _container;
      }
      
      protected function get activeSpriteCount() : int
      {
         return _SafeStr_7813;
      }
      
      public function get width() : int
      {
         return _SafeStr_7400 * _SafeStr_3537;
      }
      
      public function get height() : int
      {
         return _SafeStr_7548 * _SafeStr_3537;
      }
      
      public function set screenOffsetX(param1:int) : void
      {
         _SafeStr_7470.x -= param1 - _SafeStr_6875;
         _SafeStr_6875 = param1;
      }
      
      public function set screenOffsetY(param1:int) : void
      {
         _SafeStr_7470.y -= param1 - _SafeStr_6886;
         _SafeStr_6886 = param1;
      }
      
      public function get screenOffsetX() : int
      {
         return _SafeStr_6875;
      }
      
      public function get screenOffsetY() : int
      {
         return _SafeStr_6886;
      }
      
      public function get displayObject() : DisplayObject
      {
         return _SafeStr_6674;
      }
      
      public function get geometry() : IRoomGeometry
      {
         return _geometry;
      }
      
      public function set mouseListener(param1:IRoomRenderingCanvasMouseListener) : void
      {
         _SafeStr_8641 = param1;
      }
      
      public function set useMask(param1:Boolean) : void
      {
         if(param1 && !_SafeStr_7774)
         {
            _SafeStr_7774 = true;
            if(_SafeStr_6722 != null && !_SafeStr_6674.contains(_SafeStr_6722))
            {
               _SafeStr_6674.addChild(_SafeStr_6722);
               _display.mask = _SafeStr_6722;
            }
            if(_SafeStr_6674.contains(_SafeStr_6969))
            {
               _SafeStr_6674.removeChild(_SafeStr_6969);
            }
            if(_SafeStr_6674.contains(_SafeStr_6830))
            {
               _SafeStr_6674.removeChild(_SafeStr_6830);
            }
         }
         else if(!param1 && _SafeStr_7774)
         {
            _SafeStr_7774 = false;
            if(_SafeStr_6722 != null && _SafeStr_6674.contains(_SafeStr_6722))
            {
               _SafeStr_6674.removeChild(_SafeStr_6722);
               _display.mask = null;
            }
         }
      }
      
      public function getSortableSpriteList() : Vector.<RoomObjectSpriteData>
      {
         return _roomObjectCache.getSortableSpriteList();
      }
      
      public function getPlaneSortableSprites() : Array
      {
         return _roomObjectCache.getPlaneSortableSprites();
      }
      
      public function setScale(param1:Number, param2:Point = null, param3:Point = null, param4:Boolean = false) : void
      {
         if(!_SafeStr_6674 || !_SafeStr_6674.stage || !_display)
         {
            return;
         }
         if(param2 == null)
         {
            param2 = new Point(_SafeStr_6674.stage.stageWidth / 2,_SafeStr_6674.stage.stageHeight / 2);
         }
         if(param3 == null)
         {
            param3 = param2;
         }
         param2 = _display.globalToLocal(param2);
         _SafeStr_3537 = param1;
         screenOffsetX = param3.x - param2.x * param1;
         screenOffsetY = param3.y - param2.y * param1;
      }
      
      public function get scale() : Number
      {
         return _SafeStr_3537;
      }
      
      public function takeScreenShot() : BitmapData
      {
         _SafeStr_7562 = true;
         var _loc5_:Number = _SafeStr_3537;
         var _loc2_:int = _SafeStr_6875;
         var _loc1_:int = _SafeStr_6886;
         var _loc6_:String = _display.stage.quality;
         setScale(1);
         _SafeStr_6875 = 0;
         _SafeStr_6886 = 0;
         _display.stage.quality = "low";
         render(-1,true);
         var _loc3_:BitmapData = new BitmapData(_display.width,_display.height,true,0);
         var _loc4_:Rectangle = _display.getBounds(_display);
         _loc3_.draw(_display,new Matrix(1,0,0,1,-_loc4_.x,-_loc4_.y));
         _SafeStr_7562 = false;
         setScale(_loc5_);
         _SafeStr_6875 = _loc2_;
         _SafeStr_6886 = _loc1_;
         _display.stage.quality = _loc6_;
         return _loc3_;
      }
      
      public function skipSpriteVisibilityChecking() : void
      {
         _SafeStr_7562 = true;
         render(-1,true);
      }
      
      public function set fpsCounterEnabled(param1:Boolean) : void
      {
         _SafeStr_9497 = param1;
         if(!param1)
         {
            _SafeStr_6969.text = "";
            _SafeStr_6830.text = "";
         }
      }
      
      public function resumeSpriteVisibilityChecking() : void
      {
         _SafeStr_7562 = false;
      }
      
      public function dispose() : void
      {
         cleanSprites(0,true);
         if(_geometry != null)
         {
            _geometry.dispose();
            _geometry = null;
         }
         if(_SafeStr_6722 != null)
         {
            _SafeStr_6722 = null;
         }
         if(_bitmapDataCache != null)
         {
            _bitmapDataCache.dispose();
            _bitmapDataCache = null;
         }
         if(_roomObjectCache != null)
         {
            _roomObjectCache.dispose();
            _roomObjectCache = null;
         }
         _container = null;
         if(_SafeStr_6674 != null)
         {
            while(_SafeStr_6674.numChildren > 0)
            {
               _SafeStr_6674.removeChildAt(0);
            }
            _SafeStr_6674 = null;
         }
         _display = null;
         _SafeStr_6722 = null;
         _SafeStr_7230 = [];
         if(_SafeStr_7486 != null)
         {
            _SafeStr_7486.dispose();
            _SafeStr_7486 = null;
         }
         var _loc1_:int = 0;
         if(_SafeStr_7386 != null)
         {
            _loc1_ = 0;
            while(_loc1_ < _SafeStr_7386.length)
            {
               cleanSprite(_SafeStr_7386[_loc1_] as _SafeCls_6376,true);
               _loc1_++;
            }
            _SafeStr_7386 = [];
         }
         if(_eventCache != null)
         {
            _eventCache.dispose();
            _eventCache = null;
         }
         _SafeStr_8641 = null;
         _SafeStr_7217 = null;
         _SafeStr_7384 = null;
      }
      
      public function initialize(param1:int, param2:int) : void
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         if(param2 < 1)
         {
            param2 = 1;
         }
         if(_SafeStr_6722 != null)
         {
            _SafeStr_6722.graphics.clear();
         }
         else
         {
            _SafeStr_6722 = new Sprite();
            _SafeStr_6722.name = "mask";
            if(_SafeStr_7774)
            {
               _SafeStr_6674.addChild(_SafeStr_6722);
               _display.mask = _SafeStr_6722;
            }
         }
         _SafeStr_6722.graphics.beginFill(0);
         _SafeStr_6722.graphics.drawRect(0,0,param1,param2);
         _SafeStr_7400 = param1;
         _SafeStr_7548 = param2;
         _SafeStr_6969.x = param1 - (_SafeStr_6969.width + 10);
         _SafeStr_6969.y = 220;
         _SafeStr_6830.x = param1 - (_SafeStr_6830.width + 120);
         _SafeStr_6830.y = param2 - (_SafeStr_6830.height + 40);
      }
      
      public function roomObjectRemoved(param1:String) : void
      {
         _roomObjectCache.removeObjectCache(param1);
      }
      
      public function render(param1:int, param2:Boolean = false) : void
      {
         if(param1 == -1)
         {
            param1 == _SafeStr_8656 + 1;
         }
         _skipObjectUpdate = !_skipObjectUpdate;
         var _loc6_:int = 0;
         if(_container == null || _geometry == null)
         {
            return;
         }
         if(param1 == _SafeStr_8656)
         {
            return;
         }
         calculateUpdateInterval(param1);
         _bitmapDataCache.compress();
         var _loc7_:int = _container.getRoomObjectCount();
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:String = "";
         var _loc9_:IRoomObject = null;
         if(_SafeStr_7400 != _SafeStr_9810 || _SafeStr_7548 != _SafeStr_9545)
         {
            param2 = true;
         }
         if(_display.x != _SafeStr_6875 || _display.y != _SafeStr_6886 || _display.scaleX != _SafeStr_3537)
         {
            _display.x = _SafeStr_6875;
            _display.y = _SafeStr_6886;
            _display.scaleX = _SafeStr_3537;
            _display.scaleY = _SafeStr_3537;
            param2 = true;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc7_)
         {
            _loc9_ = _container.getRoomObjectWithIndex(_loc4_);
            if(_loc9_ != null)
            {
               _loc8_ = _container.getRoomObjectIdWithIndex(_loc4_);
               _loc5_ += renderObject(_loc9_,_loc8_,param1,param2,_loc5_);
            }
            _loc4_++;
         }
         _SafeStr_7230.sortOn("z",16);
         _SafeStr_7230.reverse();
         if(_loc5_ < _SafeStr_7230.length)
         {
            _SafeStr_7230.splice(_loc5_);
         }
         var _loc3_:_SafeCls_6341 = null;
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = _SafeStr_7230[_loc4_] as _SafeCls_6341;
            if(_loc3_ != null)
            {
               updateSprite(_loc4_,_loc3_);
            }
            _loc4_++;
         }
         cleanSprites(_loc5_);
         _SafeStr_8656 = param1;
         _SafeStr_9810 = _SafeStr_7400;
         _SafeStr_9545 = _SafeStr_7548;
      }
      
      private function calculateUpdateInterval(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         if(_SafeStr_8656 > 0)
         {
            _loc5_ = param1 - _SafeStr_8656;
            if(_loc5_ > 60 * 3)
            {
               _SafeCls_48.log("Really slow frame update " + _loc5_ + "ms");
               _SafeStr_8434 = _loc5_;
            }
            if(_loc5_ <= 1000)
            {
               _SafeStr_7612 = _SafeStr_7612 + 1;
               if(_SafeStr_7612 == 50 + 1)
               {
                  _SafeStr_7153 = _loc5_;
                  _SafeStr_8143 = _SafeStr_10101;
               }
               else if(_SafeStr_7612 > 50 + 1)
               {
                  _loc4_ = _SafeStr_7612 - 50;
                  _SafeStr_7153 = _SafeStr_7153 * (_loc4_ - 1) / _loc4_ + _loc5_ / _loc4_;
                  _SafeStr_8143 = _SafeStr_8143 * (_loc4_ - 1) / _loc4_ + _SafeStr_10101 / _loc4_;
                  if(_SafeStr_7612 > 50 + 50)
                  {
                     _SafeStr_7612 = 50;
                     if(!_runningSlow && _SafeStr_7153 > 60)
                     {
                        _runningSlow = true;
                        _SafeCls_48.log("Room canvas updating really slow - now entering frame skipping mode...");
                     }
                     else if(_runningSlow && _SafeStr_7153 < 50)
                     {
                        _runningSlow = false;
                        _SafeCls_48.log("Room canvas updating fast again - now entering normal frame mode...");
                     }
                     if(_SafeStr_9497)
                     {
                        var _loc2_:String = (1000 / _SafeStr_7153).toFixed(1);
                        var _loc6_:String = _SafeStr_8143.toFixed(1);
                        var _loc3_:uint = System.totalMemory / 1000000;
                        if(_SafeStr_8143 < 1)
                        {
                           _loc6_ = "<1.0";
                        }
                        var _loc7_:String = null + " fps" + "\n" + "render " + null + "ms" + "\n" + "mem " + 0 + " MB";
                        if(_SafeStr_8434 > 0)
                        {
                           _loc7_ = null + ("\nhalted " + _SafeStr_8434 + "ms");
                        }
                        _SafeStr_6969.text = null;
                        _SafeStr_6830.text = null;
                     }
                     _SafeStr_8434 = 0;
                  }
               }
            }
         }
      }
      
      protected function getRoomObjectCacheItem(param1:String) : _SafeCls_6363
      {
         return _roomObjectCache.getObjectCache(param1);
      }
      
      private function renderObject(param1:IRoomObject, param2:String, param3:int, param4:Boolean, param5:int) : int
      {
         var _loc8_:IRoomObjectSpriteVisualization = param1.getVisualization() as IRoomObjectSpriteVisualization;
         if(_loc8_ == null)
         {
            _roomObjectCache.removeObjectCache(param2);
            return 0;
         }
         var _loc9_:_SafeCls_6363 = getRoomObjectCacheItem(param2);
         _loc9_.objectId = param1.getId();
         var _loc20_:_SafeCls_6320 = _loc9_.location;
         var _loc7_:_SafeCls_6358 = _loc9_.sprites;
         var _loc10_:IVector3d = _loc20_.getScreenLocation(param1,_geometry);
         if(_loc10_ == null)
         {
            _roomObjectCache.removeObjectCache(param2);
            return 0;
         }
         _loc8_.update(_geometry,param3,!_loc7_.isEmpty || param4,_skipObjectUpdate && _runningSlow);
         var _loc17_:Boolean = _loc20_.locationChanged;
         if(_loc17_)
         {
            param4 = true;
         }
         if(!_loc7_.needsUpdate(_loc8_.getInstanceId(),_loc8_.getUpdateID()) && !param4)
         {
            return _loc7_.spriteCount;
         }
         var _loc12_:int = _loc8_.spriteCount;
         var _loc16_:int = int(_loc10_.x);
         var _loc15_:int = int(_loc10_.y);
         var _loc13_:Number = Number(_loc10_.z);
         if(_loc16_ > 0)
         {
            _loc13_ += _loc16_ * 1.2e-7;
         }
         else
         {
            _loc13_ += -_loc16_ * 1.2e-7;
         }
         _loc16_ += int(_SafeStr_7400 / 2);
         _loc15_ += int(_SafeStr_7548 / 2);
         var _loc19_:int = 0;
         var _loc18_:_SafeCls_6341 = null;
         var _loc6_:IRoomObjectSprite = null;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc14_:int = 0;
         while(0 < _loc12_)
         {
            _loc6_ = _loc8_.getSprite(0);
            if(_loc6_ != null && _loc6_.visible)
            {
               var _loc11_:BitmapData = _loc6_.asset;
               if(_loc11_ != null)
               {
                  _loc21_ = _loc16_ + _loc6_.offsetX + _SafeStr_6875;
                  _loc22_ = _loc15_ + _loc6_.offsetY + _SafeStr_6886;
                  if(rectangleVisible(_loc21_,_loc22_,null.width,null.height))
                  {
                     _loc18_ = _loc7_.getSprite(_loc19_);
                     if(_loc18_ == null)
                     {
                        _loc18_ = new _SafeCls_6341();
                        _loc7_.addSprite(_loc18_);
                        _SafeStr_7230.push(_loc18_);
                        _loc18_.name = param2;
                     }
                     _loc18_.sprite = _loc6_;
                     if(_loc6_.spriteType == RoomObjectSpriteType.AVATAR || _loc6_.spriteType == RoomObjectSpriteType._SafeStr_9476)
                     {
                        _loc18_.sprite.libraryAssetName = param1.getAvatarLibraryAssetName();
                     }
                     _loc18_.x = _loc21_ - _SafeStr_6875;
                     _loc18_.y = _loc22_ - _SafeStr_6886;
                     _loc18_.z = _loc13_ + _loc6_.relativeDepth + 3.7e-11 * param5;
                     _loc19_++;
                     param5++;
                  }
               }
            }
            _loc14_++;
         }
         _loc7_.setSpriteCount(_loc19_);
         return _loc19_;
      }
      
      private function rectangleVisible(param1:int, param2:int, param3:int, param4:int) : Boolean
      {
         if(_SafeStr_7562)
         {
            return true;
         }
         param1 = (param1 - _SafeStr_6875) * _SafeStr_3537 + _SafeStr_6875;
         param2 = (param2 - _SafeStr_6886) * _SafeStr_3537 + _SafeStr_6886;
         param3 *= _SafeStr_3537;
         param4 *= _SafeStr_3537;
         if(param1 < _SafeStr_7400 && param1 + param3 >= 0 && (param2 < _SafeStr_7548 && param2 + param4 >= 0))
         {
            if(!_SafeStr_10225)
            {
               return true;
            }
            return rectangleVisibleWithExclusion(param1,param2,param3,param4);
         }
         return false;
      }
      
      private function rectangleVisibleWithExclusion(param1:int, param2:int, param3:int, param4:int) : Boolean
      {
         if(param1 < 0)
         {
            param3 += param1;
            param1 = 0;
         }
         if(param2 < 0)
         {
            param4 += param2;
            param2 = 0;
         }
         if(param1 + param3 >= _SafeStr_7400)
         {
            param3 -= _SafeStr_7400 + 1 - (param1 + param3);
         }
         if(param2 + param4 >= _SafeStr_7548)
         {
            param4 -= _SafeStr_7548 + 1 - (param2 + param4);
         }
         for each(var _loc5_ in _SafeStr_9888)
         {
            if(param1 >= _loc5_.left && param1 + param3 < _loc5_.right && param2 >= _loc5_.top && param2 + param4 < _loc5_.bottom)
            {
               return false;
            }
         }
         return true;
      }
      
      protected function getSprite(param1:int) : _SafeCls_6376
      {
         if(param1 < 0 || param1 >= _SafeStr_8223)
         {
            return null;
         }
         return _display.getChildAt(param1) as _SafeCls_6376;
      }
      
      private function createSprite(param1:_SafeCls_6341, param2:int = -1) : void
      {
         var _loc4_:_SafeCls_6376 = null;
         var _loc3_:IRoomObjectSprite = param1.sprite;
         if(_SafeStr_7386.length > 0)
         {
            _loc4_ = _SafeStr_7386.pop() as _SafeCls_6376;
         }
         if(_loc4_ == null)
         {
            _loc4_ = new _SafeCls_6376();
         }
         _loc4_.x = param1.x;
         _loc4_.y = param1.y;
         _loc4_.offsetRefX = _loc3_.offsetX;
         _loc4_.offsetRefY = _loc3_.offsetY;
         _loc4_.identifier = param1.name;
         _loc4_.alpha = _loc3_.alpha / 255;
         _loc4_.tag = _loc3_.tag;
         _loc4_.blendMode = _loc3_.blendMode;
         _loc4_.filters = _loc3_.filters;
         _loc4_.varyingDepth = _loc3_.varyingDepth;
         _loc4_.clickHandling = _loc3_.clickHandling;
         _loc4_.skipMouseHandling = _loc3_.skipMouseHandling;
         _loc4_.smoothing = false;
         _loc4_.pixelSnapping = "always";
         _loc4_.bitmapData = getBitmapData(_loc3_.asset,_loc3_.assetName,_loc3_.flipH,_loc3_.flipV,_loc3_.color);
         updateEnterRoomEffect(_loc4_,_loc3_);
         _loc4_.alphaTolerance = _loc3_.alphaTolerance;
         if(param2 < 0 || param2 >= _SafeStr_8223)
         {
            _display.addChild(_loc4_);
            _SafeStr_8223 = _SafeStr_8223 + 1;
         }
         else
         {
            _display.addChildAt(_loc4_,param2);
         }
         _SafeStr_7813 = _SafeStr_7813 + 1;
      }
      
      private function updateSprite(param1:int, param2:_SafeCls_6341) : Boolean
      {
         var _loc5_:Number = NaN;
         if(param1 >= _SafeStr_8223)
         {
            createSprite(param2);
            return true;
         }
         var _loc3_:IRoomObjectSprite = param2.sprite;
         var _loc6_:_SafeCls_6376 = getSprite(param1);
         if(_loc6_ != null)
         {
            if(_loc6_.varyingDepth != _loc3_.varyingDepth)
            {
               if(_loc6_.varyingDepth && !_loc3_.varyingDepth)
               {
                  _display.removeChildAt(param1);
                  _SafeStr_7386.push(_loc6_);
                  return updateSprite(param1,param2);
               }
               createSprite(param2,param1);
               return true;
            }
            if(_loc6_.needsUpdate(_loc3_.instanceId,_loc3_.updateId) || RoomEnterEffect.isVisualizationOn())
            {
               _loc6_.alphaTolerance = _loc3_.alphaTolerance;
               _loc5_ = _loc3_.alpha / 255;
               if(_loc6_.alpha != _loc5_)
               {
                  _loc6_.alpha = _loc5_;
               }
               _loc6_.identifier = param2.name;
               _loc6_.tag = _loc3_.tag;
               _loc6_.varyingDepth = _loc3_.varyingDepth;
               _loc6_.blendMode = _loc3_.blendMode;
               _loc6_.clickHandling = _loc3_.clickHandling;
               _loc6_.skipMouseHandling = _loc3_.skipMouseHandling;
               _loc6_.filters = _loc3_.filters;
               var _loc4_:BitmapData = getBitmapData(_loc3_.asset,_loc3_.assetName,_loc3_.flipH,_loc3_.flipV,_loc3_.color);
               if(_loc6_.bitmapData != null)
               {
                  _loc6_.bitmapData = null;
               }
               updateEnterRoomEffect(_loc6_,_loc3_);
            }
            if(_loc6_.x != param2.x)
            {
               _loc6_.x = param2.x;
            }
            if(_loc6_.y != param2.y)
            {
               _loc6_.y = param2.y;
            }
            _loc6_.offsetRefX = _loc3_.offsetX;
            _loc6_.offsetRefY = _loc3_.offsetY;
            return true;
         }
         return false;
      }
      
      private function updateEnterRoomEffect(param1:_SafeCls_6376, param2:IRoomObjectSprite) : void
      {
         if(!RoomEnterEffect.isVisualizationOn() || param1.bitmapData == null || param2 == null)
         {
            return;
         }
         switch(param2.spriteType)
         {
            default:
               param1.alpha = RoomEnterEffect.getDelta(0.1);
               break;
            case RoomObjectSpriteType.ROOM_PLANE:
               param1.alpha = RoomEnterEffect.getDelta(0.9);
               break;
            case RoomObjectSpriteType.AVATAR:
               param1.alpha = RoomEnterEffect.getDelta(0.5);
               break;
            case RoomObjectSpriteType._SafeStr_9476:
         }
      }
      
      private function cleanSprites(param1:int, param2:Boolean = false) : void
      {
         var _loc4_:int = 0;
         if(_display == null)
         {
            return;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         var _loc3_:_SafeCls_6376 = null;
         if(param1 < _SafeStr_7813 || _SafeStr_7813 == 0)
         {
            _loc4_ = _SafeStr_8223 - 1;
            while(_loc4_ >= param1)
            {
               _loc3_ = getSprite(_loc4_);
               cleanSprite(_loc3_,param2);
               _loc4_--;
            }
         }
         _SafeStr_7813 = param1;
      }
      
      private function cleanSprite(param1:_SafeCls_6376, param2:Boolean) : void
      {
         if(param1 != null)
         {
            if(!param2)
            {
               param1.bitmapData = null;
            }
            else
            {
               param1.dispose();
            }
         }
      }
      
      private function getSortableSprite(param1:int) : _SafeCls_6341
      {
         if(param1 < 0 || param1 >= _SafeStr_7230.length)
         {
            return null;
         }
         return _SafeStr_7230[param1] as _SafeCls_6341;
      }
      
      private function getBitmapData(param1:BitmapData, param2:String, param3:Boolean, param4:Boolean, param5:int) : BitmapData
      {
         param5 &= 16777215;
         if(!param3 && !param4 && param5 == 16777215)
         {
            return param1;
         }
         var _loc7_:_SafeCls_6456 = null;
         var _loc6_:String = "";
         if((param3 || param4) && param5 != 16777215)
         {
            _loc6_ = param2 + " " + param5 + (param3 ? " FH" : "") + (param4 ? " FV" : "");
            if(param2.length > 0)
            {
               _loc7_ = _bitmapDataCache.getBitmapData(_loc6_);
            }
            if(_loc7_ == null)
            {
               _loc7_ = getColoredBitmapData(param1,param2,param5);
               if(_loc7_ != null)
               {
                  _loc7_ = getFlippedBitmapData(_loc7_,param2,true,param3,param4);
                  if(param2.length > 0)
                  {
                     _bitmapDataCache.addBitmapData(_loc6_,_loc7_);
                  }
                  return _loc7_;
               }
               _loc7_ = getFlippedBitmapData(param1,param2,true,param3,param4);
               if(_loc7_ != null)
               {
                  _loc7_ = getColoredBitmapData(_loc7_,"",param5,true);
                  if(param2.length > 0)
                  {
                     _bitmapDataCache.addBitmapData(_loc6_,_loc7_);
                  }
                  return _loc7_;
               }
               _loc7_ = getColoredBitmapData(param1,param2,param5,true);
               _loc7_ = getFlippedBitmapData(_loc7_,param2,true,param3,param4);
               if(param2.length > 0)
               {
                  _bitmapDataCache.addBitmapData(_loc6_,_loc7_);
               }
            }
         }
         else if(param3 || param4)
         {
            _loc7_ = getFlippedBitmapData(param1,param2,true,param3,param4);
         }
         else
         {
            if(param5 == 16777215)
            {
               return param1;
            }
            _loc7_ = getColoredBitmapData(param1,param2,param5,true);
         }
         return _loc7_;
      }
      
      private function getFlippedBitmapData(param1:BitmapData, param2:String, param3:Boolean = false, param4:Boolean = true, param5:Boolean = false) : _SafeCls_6456
      {
         var _loc6_:String = param2 + (param4 ? " FH" : "") + (param5 ? " FV" : "");
         var _loc7_:_SafeCls_6456 = null;
         if(param2.length > 0)
         {
            _loc7_ = _bitmapDataCache.getBitmapData(_loc6_);
            if(!param3)
            {
               return _loc7_;
            }
         }
         if(_loc7_ == null)
         {
            try
            {
               _loc7_ = new _SafeCls_6456(param1.width,param1.height,true,16777215);
            }
            catch(e:Error)
            {
               _loc7_ = new _SafeCls_6456(1,1,true,16777215);
            }
            _SafeStr_7384.identity();
            if(param4)
            {
               _SafeStr_7384.scale(-1,1);
               _SafeStr_7384.translate(param1.width,0);
            }
            if(param5)
            {
               _SafeStr_7384.scale(1,-1);
               _SafeStr_7384.translate(0,param1.height);
            }
            _loc7_.draw(param1,_SafeStr_7384);
            if(param2.length > 0)
            {
               _bitmapDataCache.addBitmapData(_loc6_,_loc7_);
            }
         }
         return _loc7_;
      }
      
      private function getColoredBitmapData(param1:BitmapData, param2:String, param3:int, param4:Boolean = false) : _SafeCls_6456
      {
         var _loc5_:* = 0;
         var _loc10_:* = 0;
         var _loc6_:* = 0;
         var _loc11_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc7_:String = param2 + " " + param3;
         var _loc9_:_SafeCls_6456 = null;
         if(param2.length > 0)
         {
            _loc9_ = _bitmapDataCache.getBitmapData(_loc7_);
            if(!param4)
            {
               return _loc9_;
            }
         }
         if(_loc9_ == null)
         {
            _loc5_ = param3 >> 16 & 0xFF;
            _loc10_ = param3 >> 8 & 0xFF;
            _loc6_ = param3 & 0xFF;
            _loc11_ = _loc5_ / 255;
            _loc8_ = _loc10_ / 255;
            _loc12_ = _loc6_ / 255;
            try
            {
               _loc9_ = new _SafeCls_6456(param1.width,param1.height,true,16777215);
               _loc9_.copyPixels(param1,param1.rect,ZERO_POINT);
            }
            catch(e:Error)
            {
               _loc9_ = new _SafeCls_6456(1,1,true,16777215);
            }
            _SafeStr_7217.redMultiplier = _loc11_;
            _SafeStr_7217.greenMultiplier = _loc8_;
            _SafeStr_7217.blueMultiplier = _loc12_;
            _loc9_.colorTransform(_loc9_.rect,_SafeStr_7217);
            if(param2.length > 0)
            {
               _bitmapDataCache.addBitmapData(_loc7_,_loc9_);
            }
         }
         return _loc9_;
      }
      
      protected function getObjectId(param1:_SafeCls_6376) : String
      {
         var _loc2_:* = null;
         if(param1 != null)
         {
            return param1.identifier;
         }
         return "";
      }
      
      public function handleMouseEvent(param1:int, param2:int, param3:String, param4:Boolean, param5:Boolean, param6:Boolean, param7:Boolean) : Boolean
      {
         param1 -= _SafeStr_6875;
         param2 -= _SafeStr_6886;
         _SafeStr_7470.x = param1 / _SafeStr_3537;
         _SafeStr_7470.y = param2 / _SafeStr_3537;
         if(_SafeStr_8070 > 0 && param3 == "mouseMove")
         {
            return _SafeStr_9181;
         }
         _SafeStr_9181 = checkMouseHits(param1 / _SafeStr_3537,param2 / _SafeStr_3537,param3,param4,param5,param6,param7);
         _SafeStr_8070 = _SafeStr_8070 + 1;
         return _SafeStr_9181;
      }
      
      protected function createMouseEvent(param1:int, param2:int, param3:int, param4:int, param5:String, param6:String, param7:Boolean, param8:Boolean, param9:Boolean, param10:Boolean) : RoomSpriteMouseEvent
      {
         var _loc13_:Number = param1 - _SafeStr_7400 / 2;
         var _loc14_:Number = param2 - _SafeStr_7548 / 2;
         var _loc11_:String = "canvas_" + _SafeStr_2485;
         var _loc12_:RoomSpriteMouseEvent = null;
         return new RoomSpriteMouseEvent(param5,_loc11_ + "_" + _SafeStr_9330,_loc11_,param6,_loc13_,_loc14_,param3,param4,param8,param7,param9,param10);
      }
      
      private function checkMouseClickHits(param1:Number, param2:Number, param3:Boolean, param4:Boolean = false, param5:Boolean = false, param6:Boolean = false, param7:Boolean = false) : Boolean
      {
         var _loc10_:String = null;
         var _loc11_:Boolean = false;
         var _loc15_:String = "";
         var _loc12_:_SafeCls_6376 = null;
         var _loc14_:RoomSpriteMouseEvent = null;
         var _loc9_:String = "click";
         if(param3)
         {
            _loc9_ = "doubleClick";
         }
         var _loc13_:Array = [];
         var _loc8_:int = 0;
         _loc8_ = activeSpriteCount - 1;
         while(_loc8_ >= 0)
         {
            _loc12_ = getSprite(_loc8_);
            if(_loc12_ != null && _loc12_.clickHandling)
            {
               if(_loc12_.hitTest(param1 - _loc12_.x,param2 - _loc12_.y))
               {
                  _loc15_ = getObjectId(_loc12_);
                  if(_loc13_.indexOf(_loc15_) < 0)
                  {
                     _loc10_ = _loc12_.tag;
                     _loc14_ = createMouseEvent(param1,param2,param1 - _loc12_.x,param2 - _loc12_.y,_loc9_,_loc10_,param4,param5,param6,param7);
                     bufferMouseEvent(_loc14_,_loc15_);
                     _loc13_.push(_loc15_);
                  }
               }
               _loc11_ = true;
            }
            _loc8_--;
         }
         processMouseEvents();
         return _loc11_;
      }
      
      private function checkMouseHits(param1:int, param2:int, param3:String, param4:Boolean = false, param5:Boolean = false, param6:Boolean = false, param7:Boolean = false) : Boolean
      {
         var _loc12_:String = null;
         var _loc16_:String = null;
         var _loc11_:int = 0;
         var _loc13_:Boolean = false;
         var _loc18_:String = "";
         var _loc14_:_SafeCls_6376 = null;
         var _loc17_:RoomSpriteMouseEvent = null;
         var _loc15_:Array = [];
         var _loc8_:_SafeCls_6359 = null;
         var _loc10_:int = 0;
         _loc10_ = activeSpriteCount - 1;
         while(_loc10_ >= 0)
         {
            _loc14_ = getSprite(_loc10_) as _SafeCls_6376;
            if(_loc14_ != null && _loc14_.hitTestPoint(param1 - _loc14_.x,param2 - _loc14_.y))
            {
               if(!_loc14_.skipMouseHandling)
               {
                  if(!(_loc14_.clickHandling && (param3 == "click" || param3 == "doubleClick")))
                  {
                     _loc18_ = getObjectId(_loc14_);
                     if(_loc15_.indexOf(_loc18_) < 0)
                     {
                        _loc12_ = _loc14_.tag;
                        _loc8_ = _SafeStr_7486.getValue(_loc18_) as _SafeCls_6359;
                        if(_loc8_ != null)
                        {
                           if(_loc8_.spriteTag != _loc12_)
                           {
                              _loc17_ = createMouseEvent(0,0,0,0,"rollOut",_loc8_.spriteTag,param4,param5,param6,param7);
                              bufferMouseEvent(_loc17_,_loc18_);
                           }
                        }
                        if(param3 == "mouseMove" && (_loc8_ == null || _loc8_.spriteTag != _loc12_))
                        {
                           _loc17_ = createMouseEvent(param1,param2,param1 - _loc14_.x,param2 - _loc14_.y,"rollOver",_loc12_,param4,param5,param6,param7);
                        }
                        else
                        {
                           _loc17_ = createMouseEvent(param1,param2,param1 - _loc14_.x,param2 - _loc14_.y,param3,_loc12_,param4,param5,param6,param7);
                           _loc17_.spriteOffsetX = _loc14_.offsetRefX;
                           _loc17_.spriteOffsetY = _loc14_.offsetRefY;
                        }
                        if(_loc8_ == null)
                        {
                           _loc8_ = new _SafeCls_6359();
                           _loc8_.objectId = _loc18_;
                           _SafeStr_7486.add(_loc18_,_loc8_);
                        }
                        _loc8_.spriteTag = _loc12_;
                        if(param3 != "mouseMove" || param1 != _SafeStr_9867 || param2 != _SafeStr_10050)
                        {
                           bufferMouseEvent(_loc17_,_loc18_);
                        }
                        _loc15_.push(_loc18_);
                     }
                     _loc13_ = true;
                  }
               }
            }
            _loc10_--;
         }
         var _loc9_:Array = _SafeStr_7486.getKeys();
         _loc10_ = 0;
         while(_loc10_ < _loc9_.length)
         {
            _loc16_ = _loc9_[_loc10_] as String;
            _loc11_ = int(_loc15_.indexOf(_loc16_));
            if(_loc11_ >= 0)
            {
               _loc9_[_loc10_] = null;
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < _loc9_.length)
         {
            _loc18_ = _loc9_[_loc10_] as String;
            if(_loc18_ != null)
            {
               _loc8_ = _SafeStr_7486.remove(_loc18_) as _SafeCls_6359;
               if(_loc8_ != null)
               {
                  _loc17_ = createMouseEvent(0,0,0,0,"rollOut",_loc8_.spriteTag,param4,param5,param6,param7);
                  bufferMouseEvent(_loc17_,_loc18_);
               }
            }
            _loc10_++;
         }
         processMouseEvents();
         _SafeStr_9867 = param1;
         _SafeStr_10050 = param2;
         return _loc13_;
      }
      
      protected function bufferMouseEvent(param1:RoomSpriteMouseEvent, param2:String) : void
      {
         if(_eventCache != null && param1 != null)
         {
            _eventCache.remove(param2);
            _eventCache.add(param2,param1);
         }
      }
      
      protected function processMouseEvents() : void
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc4_:RoomSpriteMouseEvent = null;
         var _loc6_:IRoomObject = null;
         var _loc1_:IRoomObjectMouseHandler = null;
         if(_container == null || _eventCache == null)
         {
            return;
         }
         var _loc2_:int = int(_eventCache.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(_eventCache == null)
            {
               return;
            }
            _loc5_ = _eventCache.getKey(_loc3_);
            _loc4_ = _eventCache.getWithIndex(_loc3_);
            if(_loc5_ != null && _loc4_ != null)
            {
               _loc6_ = _container.getRoomObject(_loc5_);
               if(_loc6_ != null)
               {
                  if(_SafeStr_8641 != null)
                  {
                     _SafeStr_8641.processRoomCanvasMouseEvent(_loc4_,_loc6_,geometry);
                  }
                  else
                  {
                     _loc1_ = _loc6_.getMouseHandler();
                     if(_loc1_ != null)
                     {
                        _loc1_.mouseEvent(_loc4_,_geometry);
                     }
                  }
               }
            }
            _loc3_++;
         }
         if(_eventCache)
         {
            _eventCache.reset();
         }
      }
      
      public function update() : void
      {
         if(_SafeStr_8070 == 0)
         {
            checkMouseHits(_SafeStr_7470.x,_SafeStr_7470.y,"mouseMove");
         }
         _SafeStr_8070 = 0;
         _SafeStr_9330 = _SafeStr_9330 + 1;
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:* = false;
         if(param1.type == "click" || param1.type == "doubleClick")
         {
            _loc2_ = param1.type == "doubleClick";
            checkMouseClickHits(param1.localX,param1.localY,_loc2_,param1.altKey,param1.ctrlKey,param1.shiftKey,param1.buttonDown);
         }
      }
      
      public function getId() : int
      {
         return _SafeStr_2485;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6066 = "_-K2V"
 * @identifier _SafeCls_6278 = "_-h1I"
 * @identifier _SafeCls_6320 = "_-yj"
 * @identifier _SafeCls_6341 = "_-8y"
 * @identifier _SafeCls_6358 = "_-K1t"
 * @identifier _SafeCls_6359 = "_-92Y"
 * @identifier _SafeCls_6363 = "_-E2s"
 * @identifier _SafeCls_6376 = "_-FQ"
 * @identifier _SafeCls_6448 = "_-91v"
 * @identifier _SafeCls_6456 = "_-dg"
 * @identifier _SafeCls_6468 = "_-V1B"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_6674 = "_-02q"
 * @identifier _SafeStr_6722 = "_-d1T"
 * @identifier _SafeStr_6830 = "_-7n"
 * @identifier _SafeStr_6875 = "_-zQ"
 * @identifier _SafeStr_6886 = "_-L1h"
 * @identifier _SafeStr_6969 = "_-ts"
 * @identifier _SafeStr_7153 = "_-ax"
 * @identifier _SafeStr_7217 = "_-l13"
 * @identifier _SafeStr_7230 = "_-52f"
 * @identifier _SafeStr_7384 = "_-s1N"
 * @identifier _SafeStr_7386 = "_-9C"
 * @identifier _SafeStr_7400 = "_-Xd"
 * @identifier _SafeStr_7470 = "_-M1H"
 * @identifier _SafeStr_7486 = "_-5r"
 * @identifier _SafeStr_7548 = "_-92K"
 * @identifier _SafeStr_7562 = "_-Vi"
 * @identifier _SafeStr_7612 = "_-2j"
 * @identifier _SafeStr_7774 = "_-V1v"
 * @identifier _SafeStr_7813 = "_-21S"
 * @identifier _SafeStr_8070 = "_-G1s"
 * @identifier _SafeStr_8143 = "_-17"
 * @identifier _SafeStr_8223 = "_-W1O"
 * @identifier _SafeStr_8434 = "_-y1e"
 * @identifier _SafeStr_8641 = "_-hD"
 * @identifier _SafeStr_8656 = "_-IC"
 * @identifier _SafeStr_9181 = "_-l1l"
 * @identifier _SafeStr_9330 = "_-N1B"
 * @identifier _SafeStr_9476 = "_-N2f"
 * @identifier _SafeStr_9497 = "_-f1F"
 * @identifier _SafeStr_9545 = "_-91j"
 * @identifier _SafeStr_9810 = "_-6N"
 * @identifier _SafeStr_9867 = "_-E1L"
 * @identifier _SafeStr_9888 = "_-RK"
 * @identifier _SafeStr_10050 = "_-Z1T"
 * @identifier _SafeStr_10101 = "_-15"
 * @identifier _SafeStr_10225 = "_-L2O"
 */
