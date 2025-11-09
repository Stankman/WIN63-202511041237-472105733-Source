package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.events.PathResetEvent;
   import flash.events.EventDispatcher;
   
   public class LinearMovingBackgroundObject extends BackgroundObject
   {
      
      private var _SafeStr_9280:int;
      
      private var _SafeStr_9146:int;
      
      private var _SafeStr_7950:Number;
      
      private var _SafeStr_7913:Number;
      
      private var _SafeStr_8597:Number;
      
      private var _SafeStr_8385:Number;
      
      public function LinearMovingBackgroundObject(param1:int, param2:_SafeCls_5986, param3:EventDispatcher, param4:HabboLandingView, param5:String)
      {
         super(param1,param2,param3,param4,param5);
         var _loc7_:Array = param5.split(";");
         var _loc6_:String = _loc7_[0];
         _SafeStr_9280 = int(_loc7_[2]);
         _SafeStr_9146 = int(_loc7_[3]);
         _SafeStr_8597 = Number(_loc7_[4]);
         _SafeStr_8385 = Number(_loc7_[5]);
         _SafeStr_7950 = _SafeStr_9280;
         _SafeStr_7913 = _SafeStr_9146;
         sprite.assetUri = "${image.library.url}reception/" + _loc6_ + ".png";
      }
      
      override public function update(param1:uint) : void
      {
         super.update(param1);
         if(!sprite)
         {
            return;
         }
         var _loc3_:int = window.width;
         var _loc2_:int = window.height;
         _SafeStr_7950 += param1 * _SafeStr_8597;
         _SafeStr_7913 += param1 * _SafeStr_8385;
         sprite.x = _SafeStr_7950;
         sprite.y = _SafeStr_7913 + window.desktop.height;
         if(_SafeStr_8597 > 0 && sprite.x > _loc3_ || _SafeStr_8597 < 0 && sprite.x + sprite.width < 0 || _SafeStr_8385 > 0 && sprite.y > _loc2_ || _SafeStr_8385 < 0 && sprite.y + sprite.height < 0)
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
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_7913 = "_-EG"
 * @identifier _SafeStr_7950 = "_-7L"
 * @identifier _SafeStr_8385 = "_-Z1l"
 * @identifier _SafeStr_8597 = "_-MA"
 * @identifier _SafeStr_9146 = "_-By"
 * @identifier _SafeStr_9280 = "_-b1f"
 */
