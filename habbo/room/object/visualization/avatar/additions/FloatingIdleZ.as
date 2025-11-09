package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import flash.display.BitmapData;
   import flash.utils.getTimer;
   
   public class FloatingIdleZ implements _SafeCls_6172
   {
      
      private static const DELAY_BEFORE_ANIMATION:int = 2000;
      
      private static const DELAY_PER_FRAME:int = 2000;
      
      private static const STATE_DELAY:int = 0;
      
      private static const STATE_FRAME_A:int = 1;
      
      private static const STATE_FRAME_B:int = 2;
      
      protected var _SafeStr_2485:int;
      
      protected var _SafeStr_2347:AvatarVisualization;
      
      private var _asset:BitmapDataAsset;
      
      private var _startTime:int;
      
      private var _offsetY:int;
      
      private var _SafeStr_3537:Number;
      
      private var _SafeStr_2288:int = -1;
      
      public function FloatingIdleZ(param1:int, param2:AvatarVisualization)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2347 = param2;
         _startTime = getTimer();
         _SafeStr_2288 = 0;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2347 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_2347 = null;
         _asset = null;
      }
      
      protected function getAssetNameForFrame(param1:int) : String
      {
         var _loc2_:String = "left";
         if(_SafeStr_2347.angle == 135 || _SafeStr_2347.angle == 180 || _SafeStr_2347.angle == 225 || _SafeStr_2347.angle == 270)
         {
            _loc2_ = "right";
         }
         return "user_idle_" + _loc2_ + "_" + param1 + (_SafeStr_3537 < 48 ? "_small" : "") + "_png";
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         if(_SafeStr_2288 == 0)
         {
            if(getTimer() - _startTime >= 2000)
            {
               _SafeStr_2288 = 1;
               _startTime = getTimer();
               _asset = _SafeStr_2347.getAvatarRendererAsset(getAssetNameForFrame(1)) as BitmapDataAsset;
            }
         }
         if(_SafeStr_2288 == 1)
         {
            if(getTimer() - _startTime >= 2000)
            {
               _SafeStr_2288 = 2;
               _startTime = getTimer();
               _asset = _SafeStr_2347.getAvatarRendererAsset(getAssetNameForFrame(2)) as BitmapDataAsset;
            }
         }
         if(_SafeStr_2288 == 2)
         {
            if(getTimer() - _startTime >= 2000)
            {
               _SafeStr_2288 = 1;
               _startTime = getTimer();
               _asset = _SafeStr_2347.getAvatarRendererAsset(getAssetNameForFrame(1)) as BitmapDataAsset;
            }
         }
         if(_asset)
         {
            param1.asset = _asset.content as BitmapData;
            param1.alpha = 255;
            param1.visible = true;
         }
         else
         {
            param1.visible = false;
         }
         return false;
      }
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
         if(!param1)
         {
            return;
         }
         _SafeStr_3537 = param2;
         _asset = _SafeStr_2347.getAvatarRendererAsset(getAssetNameForFrame(_SafeStr_2288 == 1 ? 1 : 2)) as BitmapDataAsset;
         var _loc4_:int = 64;
         if(param2 < 48)
         {
            if(_SafeStr_2347.angle == 135 || _SafeStr_2347.angle == 180 || _SafeStr_2347.angle == 225 || _SafeStr_2347.angle == 270)
            {
               var _loc3_:int = 10;
            }
            else
            {
               _loc3_ = -16;
            }
            _offsetY = -38;
            _loc4_ = 32;
         }
         else
         {
            if(_SafeStr_2347.angle == 135 || _SafeStr_2347.angle == 180 || _SafeStr_2347.angle == 225 || _SafeStr_2347.angle == 270)
            {
               _loc3_ = 22;
            }
            else
            {
               _loc3_ = -30;
            }
            _offsetY = -70;
         }
         if(_SafeStr_2347.posture == "sit")
         {
            _offsetY += _loc4_ / 2;
         }
         else if(_SafeStr_2347.posture == "lay")
         {
            _offsetY += _loc4_ - 0.3 * _loc4_;
         }
         if(_asset != null)
         {
            param1.asset = _asset.content as BitmapData;
            param1.offsetX = 0;
            param1.offsetY = _offsetY;
            param1.relativeDepth = -0.02;
            param1.alpha = 0;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6172 = "_-CT"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2347 = "_-t17"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3537 = "_-K1q"
 */
