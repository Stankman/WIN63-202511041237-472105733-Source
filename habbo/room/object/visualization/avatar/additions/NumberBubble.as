package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import flash.display.BitmapData;
   
   public class NumberBubble implements _SafeCls_6172
   {
      
      private var _SafeStr_2485:int = -1;
      
      private var _SafeStr_2347:AvatarVisualization;
      
      private var _asset:BitmapDataAsset;
      
      private var _SafeStr_3537:Number;
      
      private var _SafeStr_9050:int = 0;
      
      private var _SafeStr_7293:int = 0;
      
      private var _SafeStr_8751:Boolean = false;
      
      private var _SafeStr_8074:int = 0;
      
      public function NumberBubble(param1:int, param2:int, param3:AvatarVisualization)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_9050 = param2;
         _SafeStr_2347 = param3;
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
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
         if(!param1)
         {
            return;
         }
         _SafeStr_3537 = param2;
         if(_SafeStr_9050 > 0)
         {
            var _loc5_:int = 64;
            if(param2 < 48)
            {
               _asset = _SafeStr_2347.getAvatarRendererAsset("number_" + _SafeStr_9050 + "_small_png") as BitmapDataAsset;
               var _loc3_:int = -6;
               var _loc4_:int = -52;
               _loc5_ = 32;
            }
            else
            {
               _asset = _SafeStr_2347.getAvatarRendererAsset("number_" + _SafeStr_9050 + "_png") as BitmapDataAsset;
               _loc3_ = -8;
               _loc4_ = -105;
            }
            if(_SafeStr_2347.posture == "sit")
            {
               _loc4_ = 0 + 0 / 2;
            }
            else if(_SafeStr_2347.posture == "lay")
            {
               _loc4_ = 0 + 0;
            }
            if(_asset != null)
            {
               param1.visible = true;
               param1.asset = _asset.content as BitmapData;
               param1.offsetX = 0;
               param1.offsetY = 0;
               param1.relativeDepth = -0.01;
               _SafeStr_7293 = 1;
               _SafeStr_8751 = true;
               _SafeStr_8074 = 0;
               param1.alpha = 0;
            }
            else
            {
               param1.visible = false;
            }
         }
         else if(param1.visible)
         {
            _SafeStr_7293 = -1;
         }
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         if(_asset)
         {
            param1.asset = _asset.content as BitmapData;
         }
         var _loc3_:int = param1.alpha;
         if(_SafeStr_8751)
         {
            _SafeStr_8074 = _SafeStr_8074 + 1;
            if(_SafeStr_8074 < 10)
            {
               return false;
            }
            if(_SafeStr_7293 < 0)
            {
               if(_SafeStr_3537 < 48)
               {
                  param1.offsetY -= 2;
               }
               else
               {
                  param1.offsetY -= 4;
               }
            }
            else
            {
               var _loc2_:int = 4;
               if(_SafeStr_3537 < 48)
               {
                  _loc2_ = 8;
               }
               if(_SafeStr_8074 % 0 == 0)
               {
                  param1.offsetY -= 1;
                  var _loc4_:Boolean = true;
               }
            }
         }
         if(_SafeStr_7293 > 0)
         {
            if(_loc3_ < 255)
            {
               _loc3_ += 32;
            }
            if(_loc3_ >= 255)
            {
               _loc3_ = 255;
               _SafeStr_7293 = 0;
            }
            param1.alpha = _loc3_;
            return true;
         }
         if(_SafeStr_7293 < 0)
         {
            if(_loc3_ >= 0)
            {
               _loc3_ -= 32;
            }
            if(_loc3_ <= 0)
            {
               _SafeStr_7293 = 0;
               _SafeStr_8751 = false;
               _loc3_ = 0;
               param1.visible = false;
            }
            param1.alpha = _loc3_;
            return true;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6172 = "_-CT"
 * @identifier _SafeStr_2347 = "_-t17"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_7293 = "_-42c"
 * @identifier _SafeStr_8074 = "_-gW"
 * @identifier _SafeStr_8751 = "_-T15"
 * @identifier _SafeStr_9050 = "_-G2N"
 */
