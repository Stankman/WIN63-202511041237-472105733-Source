package com.sulake.habbo.catalog.viewer.widgets.franksemotions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class FrankRecyclerEmotion
   {
      
      private static var _SafeStr_8803:Array = [];
      
      private var _bitmap:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_6799:Timer;
      
      private var _startTime:int;
      
      private var _SafeStr_9146:Number;
      
      private var _SafeStr_9534:Number;
      
      public function FrankRecyclerEmotion(param1:IStaticBitmapWrapperWindow)
      {
         super();
         if(_SafeStr_8803.length > 0)
         {
            _bitmap = _SafeStr_8803.pop() as IStaticBitmapWrapperWindow;
            _bitmap.y = param1.y;
         }
         else
         {
            _bitmap = param1.clone() as IStaticBitmapWrapperWindow;
         }
         var _loc3_:Array = ["franks_emotions_blush","franks_emotions_heart"];
         var _loc4_:int = Math.floor(Math.random() * _loc3_.length);
         var _loc2_:String = _loc3_[_loc4_];
         _bitmap.assetUri = _loc2_;
         _bitmap.x += Math.floor(Math.random() * 70) - 20;
         _SafeStr_9534 = -(Math.random() * 80 + 30);
         _bitmap.blend = 0;
      }
      
      public function start(param1:_SafeCls_5986) : void
      {
         param1.addChild(_bitmap);
         _startTime = getTimer();
         _SafeStr_9146 = _bitmap.y;
         _SafeStr_6799 = new Timer(16.666666666666668);
         _SafeStr_6799.addEventListener("timer",onTick);
         _SafeStr_6799.start();
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(_bitmap.disposed)
         {
            _SafeStr_6799.stop();
            _SafeStr_6799.removeEventListener("timer",onTick);
            _SafeStr_6799 = null;
            _bitmap = null;
         }
         var _loc2_:Number = (getTimer() - _startTime) / 1000;
         var _loc3_:Number = Math.min(1,_loc2_ * 1.25);
         if(_loc3_ > _bitmap.blend + 0.1 || _bitmap.blend < 1 && _loc3_ == 1)
         {
            _bitmap.blend = _loc3_;
         }
         _bitmap.y = _SafeStr_9146 + _SafeStr_9534 * _loc2_;
         if(_bitmap.y < -50)
         {
            _SafeStr_6799.stop();
            _SafeStr_6799.removeEventListener("timer",onTick);
            _SafeStr_6799 = null;
            if(_bitmap.parent)
            {
               _bitmap.parent = null;
            }
            _SafeStr_8803.push(_bitmap);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_8803 = "_-S1L"
 * @identifier _SafeStr_9146 = "_-By"
 * @identifier _SafeStr_9534 = "_-K1m"
 */
