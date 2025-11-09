package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.utils.IGraphicAsset;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.geom.Vector3D;
   
   public class FurnitureParticleSystem
   {
      
      private var _emitters:_SafeCls_58;
      
      private var _visualization:AnimatedFurnitureVisualization;
      
      private var _SafeStr_8732:int;
      
      private var _SafeStr_9408:int;
      
      private var _offsetY:int;
      
      private var _SafeStr_6645:FurnitureParticleSystemEmitter;
      
      private var _SafeStr_6617:BitmapData;
      
      private var _SafeStr_6841:IRoomObjectSprite;
      
      private var _SafeStr_7587:Boolean = false;
      
      private var _SafeStr_9775:int = 0;
      
      private var _SafeStr_9907:int = 0;
      
      private var _SafeStr_8489:Number = 1;
      
      private var _SafeStr_7504:BitmapData;
      
      private var _SafeStr_7639:ColorTransform;
      
      private var _SafeStr_8496:ColorTransform;
      
      private var _SafeStr_9035:Matrix;
      
      private var _SafeStr_8314:Matrix;
      
      private var _SafeStr_7248:Number = 1;
      
      private var _bgColor:uint = 4278190080;
      
      public function FurnitureParticleSystem(param1:AnimatedFurnitureVisualization)
      {
         super();
         _emitters = new _SafeCls_58();
         _visualization = param1;
         _SafeStr_7639 = new ColorTransform();
         _SafeStr_7639.alphaMultiplier = 1;
         _SafeStr_8496 = new ColorTransform();
         _SafeStr_9035 = new Matrix();
         _SafeStr_8314 = new Matrix();
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _emitters)
         {
            _loc1_.dispose();
         }
         _emitters = null;
         if(_SafeStr_6617)
         {
            _SafeStr_6617.dispose();
            _SafeStr_6617 = null;
         }
         if(_SafeStr_7504)
         {
            _SafeStr_7504.dispose();
            _SafeStr_7504 = null;
         }
         _SafeStr_7639 = null;
         _SafeStr_8496 = null;
         _SafeStr_9035 = null;
         _SafeStr_8314 = null;
      }
      
      public function reset() : void
      {
         if(_SafeStr_6645)
         {
            _SafeStr_6645.reset();
         }
         _SafeStr_6645 = null;
         _SafeStr_7587 = false;
         updateCanvas();
      }
      
      public function setAnimation(param1:int) : void
      {
         if(_SafeStr_6645)
         {
            _SafeStr_6645.reset();
         }
         _SafeStr_6645 = _emitters[param1];
         _SafeStr_7587 = false;
         updateCanvas();
      }
      
      private function updateCanvas() : void
      {
         if(!_SafeStr_6645)
         {
            return;
         }
         if(_SafeStr_9408 >= 0)
         {
            _SafeStr_6841 = _visualization.getSprite(_SafeStr_9408);
            if(_SafeStr_6841 && _SafeStr_6841.asset)
            {
               if(_SafeStr_6841.width <= 1 || _SafeStr_6841.height <= 1)
               {
                  return;
               }
               if(_SafeStr_6617 && (_SafeStr_6617.width != _SafeStr_6841.width || _SafeStr_6617.height != _SafeStr_6841.height))
               {
                  _SafeStr_6617 = null;
               }
               if(_SafeStr_6617 == null)
               {
                  _SafeStr_6617 = _SafeStr_6841.asset.clone();
                  if(_SafeStr_7639.alphaMultiplier != 1)
                  {
                     _SafeStr_7504 = new BitmapData(_SafeStr_6617.width,_SafeStr_6617.height,true,_bgColor);
                  }
               }
               _SafeStr_9775 = -_SafeStr_6841.offsetX;
               _SafeStr_9907 = -_SafeStr_6841.offsetY;
               _SafeStr_6841.asset = _SafeStr_6617;
            }
            if(_SafeStr_6617)
            {
               _SafeStr_6617.fillRect(_SafeStr_6617.rect,_bgColor);
            }
            if(_SafeStr_7504)
            {
               _SafeStr_7504.fillRect(_SafeStr_7504.rect,_bgColor);
            }
         }
      }
      
      public function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_6645 && _SafeStr_6645.roomObjectSpriteId == param3)
         {
            return _SafeStr_6645.y * _SafeStr_8489;
         }
         return 0;
      }
      
      public function controlsSprite(param1:int) : Boolean
      {
         if(_SafeStr_6645)
         {
            return _SafeStr_6645.roomObjectSpriteId == param1;
         }
         return false;
      }
      
      public function updateSprites() : void
      {
         if(!_SafeStr_6645 || !_SafeStr_6841)
         {
            return;
         }
         if(_SafeStr_6617 && _SafeStr_6841.asset != _SafeStr_6617)
         {
            _SafeStr_6841.asset = _SafeStr_6617;
            _SafeStr_6841.asset.width;
         }
         if(_SafeStr_7587)
         {
            if(_SafeStr_6645.roomObjectSpriteId >= 0)
            {
               _visualization.getSprite(_SafeStr_6645.roomObjectSpriteId).visible = false;
            }
         }
      }
      
      public function updateAnimation() : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc1_:Rectangle = null;
         var _loc11_:IGraphicAsset = null;
         var _loc3_:BitmapData = null;
         var _loc8_:Point = null;
         if(!_SafeStr_6645 || !_SafeStr_6841)
         {
            return;
         }
         var _loc4_:Number = 0;
         var _loc2_:int = 0;
         if(!_SafeStr_7587 && _SafeStr_6645.hasIgnited)
         {
            _SafeStr_7587 = true;
         }
         _loc2_ = _offsetY * _SafeStr_8489;
         _SafeStr_6645.update();
         if(_SafeStr_7587)
         {
            if(_SafeStr_6645.roomObjectSpriteId >= 0)
            {
               _visualization.getSprite(_SafeStr_6645.roomObjectSpriteId).visible = false;
            }
            if(!_SafeStr_6617)
            {
               updateCanvas();
            }
            _SafeStr_6617.lock();
            if(_SafeStr_7639.alphaMultiplier == 1)
            {
               _SafeStr_6617.fillRect(_SafeStr_6617.rect,_bgColor);
            }
            else
            {
               _SafeStr_6617.draw(_SafeStr_7504,_SafeStr_9035,_SafeStr_7639,"normal",null,false);
            }
            for each(var _loc7_ in _SafeStr_6645.particles)
            {
               _loc4_ = _loc7_.y;
               _loc9_ = _SafeStr_9775 + (_loc7_.x - _loc7_.z) * 10 / 10 * _SafeStr_8489;
               _loc10_ = _SafeStr_9907 - _loc2_ + (_loc4_ + (_loc7_.x + _loc7_.z) / 2) * 10 / 10 * _SafeStr_8489;
               _loc11_ = _loc7_.getAsset();
               if(_loc11_)
               {
                  _loc3_ = _loc11_.asset.content as BitmapData;
                  if(_loc7_.fade && _loc7_.alphaMultiplier < 1)
                  {
                     _SafeStr_8314.identity();
                     _SafeStr_8314.translate(_loc9_ + _loc11_.offsetX,_loc10_ + _loc11_.offsetY);
                     _SafeStr_8496.alphaMultiplier = _loc7_.alphaMultiplier;
                     _SafeStr_6617.draw(_loc3_,_SafeStr_8314,_SafeStr_8496,"normal",null,false);
                  }
                  else
                  {
                     _loc8_ = new Point(_loc9_ + _loc11_.offsetX,_loc10_ + _loc11_.offsetY);
                     _SafeStr_6617.copyPixels(_loc3_,_loc3_.rect,_loc8_,null,null,true);
                  }
               }
               else
               {
                  _loc1_ = new Rectangle(_loc9_ - 1,_loc10_ - 1,2,2);
                  _SafeStr_6617.fillRect(_loc1_,4294967295);
               }
            }
            _SafeStr_6617.unlock();
         }
      }
      
      public function parseData(param1:XML) : void
      {
         var _loc22_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc12_:Number = NaN;
         _SafeStr_8732 = parseInt(param1.@size);
         _SafeStr_9408 = param1.hasOwnProperty("@canvas_id") ? parseInt(param1.@canvas_id) : -1;
         _offsetY = param1.hasOwnProperty("@offset_y") ? parseInt(param1.@offset_y) : 10;
         _SafeStr_8489 = _SafeStr_8732 / 64;
         _SafeStr_7248 = param1.hasOwnProperty("@blend") ? Number(param1.@blend) : 1;
         _SafeStr_7248 = Math.min(_SafeStr_7248,1);
         _SafeStr_7639.alphaMultiplier = _SafeStr_7248;
         var _loc8_:String = param1.hasOwnProperty("@bgcolor") ? String(param1.@bgcolor) : "0";
         _bgColor = param1.hasOwnProperty("@bgcolor") ? parseInt(_loc8_,16) : 4278190080;
         for each(var _loc6_ in param1.emitter)
         {
            var _loc9_:int = parseInt(_loc6_.@id);
            var _loc21_:String = _loc6_.@name;
            var _loc4_:int = parseInt(_loc6_.@sprite_id);
            var _loc24_:FurnitureParticleSystemEmitter = new FurnitureParticleSystemEmitter(null,0);
            _emitters[0] = null;
            var _loc19_:int = parseInt(_loc6_.@max_num_particles);
            var _loc14_:int = parseInt(_loc6_.@particles_per_frame);
            var _loc25_:int = _loc6_.hasOwnProperty("@burst_pulse") ? parseInt(_loc6_.@burst_pulse) : 1;
            var _loc18_:int = parseInt(_loc6_.@fuse_time);
            _loc22_ = Number(_loc6_.simulation.@force);
            _loc11_ = Number(_loc6_.simulation.@direction);
            _loc20_ = Number(_loc6_.simulation.@gravity);
            _loc3_ = Number(_loc6_.simulation.@airfriction);
            var _loc15_:String = _loc6_.simulation.@shape;
            _loc12_ = Number(_loc6_.simulation.@energy);
            for each(var _loc17_ in _loc6_.particles.particle)
            {
               var _loc10_:int = parseInt(_loc17_.@lifetime);
               var _loc13_:Boolean = _loc17_.@is_emitter == "false" ? false : true;
               var _loc5_:Boolean = _loc17_.hasOwnProperty("@fade") && _loc17_.@fade == "true" ? true : false;
               var _loc16_:Array = [];
               for each(var _loc2_ in _loc17_.frame)
               {
                  var _loc23_:IGraphicAsset = _visualization.assetCollection.getAsset(_loc2_.@name);
                  null.push(null);
               }
               null.configureParticle(0,false,null,false);
            }
            null.setup(0,0,_loc22_,new Vector3D(0,_loc11_,0),_loc20_,_loc3_,null,_loc12_,0,0);
         }
      }
      
      public function copyStateFrom(param1:FurnitureParticleSystem) : void
      {
         var _loc2_:int = 0;
         if(param1._emitters && param1._SafeStr_6645)
         {
            _loc2_ = param1._emitters.getKey(param1._emitters.getValues().indexOf(param1._SafeStr_6645));
         }
         setAnimation(_loc2_);
         if(_SafeStr_6645)
         {
            _SafeStr_6645.copyStateFrom(param1._SafeStr_6645,param1._SafeStr_8732 / _SafeStr_8732);
         }
         _SafeStr_6617 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_6617 = "_-1R"
 * @identifier _SafeStr_6645 = "_-J5"
 * @identifier _SafeStr_6841 = "_-u1y"
 * @identifier _SafeStr_7248 = "_-g8"
 * @identifier _SafeStr_7504 = "_-f1j"
 * @identifier _SafeStr_7587 = "_-D0"
 * @identifier _SafeStr_7639 = "_-U1r"
 * @identifier _SafeStr_8314 = "_-m1a"
 * @identifier _SafeStr_8489 = "_-If"
 * @identifier _SafeStr_8496 = "_-FT"
 * @identifier _SafeStr_8732 = "_-U1E"
 * @identifier _SafeStr_9035 = "_-31Z"
 * @identifier _SafeStr_9408 = "_-z1T"
 * @identifier _SafeStr_9775 = "_-qA"
 * @identifier _SafeStr_9907 = "_-tz"
 */
