package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.events.PathResetEvent;
   import flash.events.EventDispatcher;
   
   public class StaticAnimatedBackgroundObject extends BackgroundObject
   {
      
      private var _SafeStr_8609:uint = 0;
      
      private var _imageBaseUri:String;
      
      private var _SafeStr_7152:int;
      
      private var _fps:int;
      
      private var _SafeStr_7950:int;
      
      private var _SafeStr_7913:int;
      
      private var _SafeStr_9182:Array;
      
      private var _SafeStr_9903:uint = 0;
      
      public function StaticAnimatedBackgroundObject(param1:int, param2:_SafeCls_5986, param3:EventDispatcher, param4:HabboLandingView, param5:String)
      {
         super(param1,param2,param3,param4,param5);
         var _loc6_:Array = param5.split(";");
         _imageBaseUri = "${image.library.url}reception/" + _loc6_[0];
         _SafeStr_7152 = int(_loc6_[2]);
         _fps = int(_loc6_[3]);
         _SafeStr_7950 = int(_loc6_[4]);
         _SafeStr_7913 = int(_loc6_[5]);
         _SafeStr_9182 = String(_loc6_[6]).split(",");
         param3.addEventListener("LWMOPRE_MOVING_OBJECT_PATH_RESET",onPathResetEvent);
         sprite.x = _SafeStr_7950;
         sprite.y = _SafeStr_7913;
      }
      
      override public function dispose() : void
      {
         events.removeEventListener("LWMOPRE_MOVING_OBJECT_PATH_RESET",onPathResetEvent);
         super.dispose();
      }
      
      override public function update(param1:uint) : void
      {
         super.update(param1);
         var _loc4_:int = 1000 / _fps;
         var _loc2_:uint = uint(_SafeStr_8609 - _SafeStr_9903);
         var _loc3_:int = _SafeStr_7152 - 1;
         if(_SafeStr_9182.length > 0)
         {
            if(_loc2_ < _SafeStr_7152 * _loc4_)
            {
               _loc3_ = _loc2_ / _loc4_;
            }
         }
         else
         {
            _loc3_ = _SafeStr_8609 % _loc4_;
         }
         sprite.assetUri = _imageBaseUri + (_loc3_ + 1) + ".png";
         _SafeStr_8609 += param1;
      }
      
      private function onPathResetEvent(param1:PathResetEvent) : void
      {
         if(_SafeStr_9182.indexOf(param1.objectId.toString()) != -1)
         {
            _SafeStr_9903 = _SafeStr_8609;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_7152 = "_-9K"
 * @identifier _SafeStr_7913 = "_-EG"
 * @identifier _SafeStr_7950 = "_-7L"
 * @identifier _SafeStr_8609 = "_-H2N"
 * @identifier _SafeStr_9182 = "_-G20"
 * @identifier _SafeStr_9903 = "_-lL"
 */
