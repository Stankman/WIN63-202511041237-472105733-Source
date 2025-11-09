package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.events.PathResetEvent;
   import com.sulake.habbo.utils._SafeCls_569;
   import flash.events.EventDispatcher;
   
   public class RandomWalkMovingBackgroundObject extends BackgroundObject
   {
      
      private var _SafeStr_9280:int;
      
      private var _SafeStr_9146:int;
      
      private var _SafeStr_9655:Number;
      
      private var _SafeStr_9517:Number;
      
      private var _SafeStr_8597:Number;
      
      private var _SafeStr_8385:Number;
      
      private var _SafeStr_9413:Number;
      
      private var _SafeStr_6799:uint = 0;
      
      private var _SafeStr_7950:Number;
      
      private var _SafeStr_7913:Number;
      
      private var _SafeStr_9293:Number = 0;
      
      private var _SafeStr_9294:Number = 0;
      
      private var _SafeStr_9656:Number = 0;
      
      private var _SafeStr_9853:Number = 0;
      
      private var _SafeStr_9149:uint;
      
      public function RandomWalkMovingBackgroundObject(param1:int, param2:_SafeCls_5986, param3:EventDispatcher, param4:HabboLandingView, param5:String)
      {
         super(param1,param2,param3,param4,param5,false);
         var _loc7_:Array = param5.split(";");
         var _loc6_:String = _loc7_[0];
         _SafeStr_9280 = int(_loc7_[2]);
         _SafeStr_9146 = int(_loc7_[3]);
         _SafeStr_8597 = Number(_loc7_[4]);
         _SafeStr_8385 = Number(_loc7_[5]);
         _SafeStr_9655 = Number(_loc7_[6]);
         _SafeStr_9517 = Number(_loc7_[7]);
         _SafeStr_9413 = int(_loc7_[8]);
         _SafeStr_7950 = _SafeStr_9280;
         _SafeStr_7913 = _SafeStr_9146;
         sprite.assetUri = "${image.library.url}" + _loc6_ + ".png";
      }
      
      override public function update(param1:uint) : void
      {
         super.update(param1);
         if(!sprite)
         {
            return;
         }
         _SafeStr_6799 += param1;
         if(_SafeStr_6799 - _SafeStr_9149 > _SafeStr_9413)
         {
            _SafeStr_9656 = _SafeStr_9293;
            _SafeStr_9853 = _SafeStr_9294;
            _SafeStr_9293 = (Math.random() * 2 - 1) * _SafeStr_9655;
            _SafeStr_9294 = (Math.random() * 2 - 1) * _SafeStr_9517;
            _SafeStr_9149 = _SafeStr_6799;
         }
         var _loc4_:int = window.width;
         var _loc2_:int = window.height;
         var _loc3_:Number = (_SafeStr_6799 - _SafeStr_9149) / _SafeStr_9413;
         _SafeStr_7950 += param1 / 1000 * (_SafeStr_8597 + _SafeCls_569.lerp(_loc3_,_SafeStr_9656,_SafeStr_9293));
         _SafeStr_7913 += param1 / 1000 * (_SafeStr_8385 + _SafeCls_569.lerp(_loc3_,_SafeStr_9853,_SafeStr_9294));
         sprite.x = _SafeStr_7950;
         sprite.y = _SafeStr_7913;
         if(_SafeStr_8597 > 0 && sprite.x > _loc4_ || _SafeStr_8597 < 0 && sprite.x + sprite.width < 0 || _SafeStr_8385 > 0 && sprite.y > _loc2_ || _SafeStr_8385 < 0 && sprite.y + sprite.height < 0)
         {
            _SafeStr_7950 = _SafeStr_9280;
            _SafeStr_7913 = _SafeStr_9146;
            events.dispatchEvent(new PathResetEvent("LWMOPRE_MOVING_OBJECT_PATH_RESET",id));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_569 = "_-H1k"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7913 = "_-EG"
 * @identifier _SafeStr_7950 = "_-7L"
 * @identifier _SafeStr_8385 = "_-Z1l"
 * @identifier _SafeStr_8597 = "_-MA"
 * @identifier _SafeStr_9146 = "_-By"
 * @identifier _SafeStr_9149 = "_-C2S"
 * @identifier _SafeStr_9280 = "_-b1f"
 * @identifier _SafeStr_9293 = "_-Gc"
 * @identifier _SafeStr_9294 = "_-k1h"
 * @identifier _SafeStr_9413 = "_-jv"
 * @identifier _SafeStr_9517 = "_-lg"
 * @identifier _SafeStr_9655 = "_-I1"
 * @identifier _SafeStr_9656 = "_-I2L"
 * @identifier _SafeStr_9853 = "_-H1B"
 */
