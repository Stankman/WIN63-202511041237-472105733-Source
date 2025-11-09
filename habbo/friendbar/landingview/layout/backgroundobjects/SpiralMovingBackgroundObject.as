package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.events.PathResetEvent;
   import flash.events.EventDispatcher;
   
   public class SpiralMovingBackgroundObject extends BackgroundObject
   {
      
      private var _startRadius:int;
      
      private var _SafeStr_9963:int;
      
      private var _posRadius:Number;
      
      private var _SafeStr_7105:Number;
      
      private var _speedRadius:Number;
      
      private var _SafeStr_9861:Number;
      
      private var _SafeStr_9775:Number;
      
      private var _SafeStr_9907:Number;
      
      public function SpiralMovingBackgroundObject(param1:int, param2:_SafeCls_5986, param3:EventDispatcher, param4:HabboLandingView, param5:String)
      {
         super(param1,param2,param3,param4,param5);
         var _loc7_:Array = param5.split(";");
         var _loc6_:String = _loc7_[0];
         _startRadius = int(_loc7_[2]);
         _SafeStr_9963 = int(_loc7_[3]);
         _speedRadius = Number(_loc7_[4]);
         _SafeStr_9861 = Number(_loc7_[5]);
         _SafeStr_9775 = Number(_loc7_[6]);
         _SafeStr_9907 = Number(_loc7_[7]);
         _posRadius = _startRadius;
         _SafeStr_7105 = _SafeStr_9963;
         sprite.assetUri = "${image.library.url}reception/" + _loc6_ + ".png";
      }
      
      override public function update(param1:uint) : void
      {
         super.update(param1);
         var _loc2_:Number = _startRadius / _posRadius;
         var _loc3_:Number = 1 + _startRadius / _posRadius / 8;
         _posRadius += param1 * _speedRadius;
         _SafeStr_7105 += param1 * _SafeStr_9861 * _loc2_;
         if(sprite.bitmapData)
         {
            if(_posRadius <= 0)
            {
               _posRadius = _startRadius;
               sprite.width = sprite.bitmapData.width;
               sprite.height = sprite.bitmapData.height;
               events.dispatchEvent(new PathResetEvent("LWMOPRE_MOVING_OBJECT_PATH_RESET",id));
            }
         }
         if(_posRadius > _startRadius)
         {
            _posRadius = 0;
            sprite.width = 0;
            sprite.height = 0;
            events.dispatchEvent(new PathResetEvent("LWMOPRE_MOVING_OBJECT_PATH_RESET",id));
         }
         if(_SafeStr_7105 < 0)
         {
            _SafeStr_7105 = 3.141592653589793 * 2;
         }
         if(_SafeStr_7105 > 3.141592653589793 * 2)
         {
            _SafeStr_7105 = 0;
         }
         sprite.x = _SafeStr_9775 + Math.sin(_SafeStr_7105) * _posRadius;
         sprite.y = _SafeStr_9907 + Math.cos(_SafeStr_7105) * _posRadius;
         if(sprite.bitmapData)
         {
            sprite.pivotPoint = 4;
            sprite.stretchedX = true;
            sprite.stretchedY = true;
            sprite.width = sprite.bitmapData.width / _loc3_;
            sprite.height = sprite.bitmapData.height / _loc3_;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_7105 = "_-A25"
 * @identifier _SafeStr_9775 = "_-qA"
 * @identifier _SafeStr_9861 = "_-D6"
 * @identifier _SafeStr_9907 = "_-tz"
 * @identifier _SafeStr_9963 = "_-pu"
 */
