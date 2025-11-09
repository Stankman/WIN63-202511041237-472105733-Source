package com.sulake.habbo.catalog.viewer.widgets.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class RecyclerEngineAnimator implements _SafeCls_47
   {
      
      private static const _SafeStr_10632:int = -88;
      
      private static const MAX_ANGLE:int = 88;
      
      private static const _SafeStr_10621:int = 82;
      
      private static const _SafeStr_10685:int = 68;
      
      private static const ANGLE_BUFFER:int = 5;
      
      private static const _SafeStr_10366:Number = 0.00008;
      
      private static const BASE_BIAS:Number = 0.35;
      
      private static const FIRST_BIAS:Number = 0.2;
      
      private static const _SafeStr_10738:int = 16;
      
      private static const RESET_TIME:int = 250;
      
      private static const SHAKE_TIMEOUT:int = 50;
      
      private static const SHAKE_PIXELS:int = 3;
      
      private static const MIN_TIME_ACTIVE:Number = 3000;
      
      private static const SHAKE_PIXELS_E:int = 24;
      
      private static const STEP_SIZE_E:int = 70;
      
      private static const STEP_DURATION_E:int = 20;
      
      private static const TOTAL_DURATION_E:int = 5000;
      
      private static const STEP_DURATION_MIN:int = 400;
      
      private static const STEP_DURATION_MAX:int = 200;
      
      private static const STEP_SIZE_MIN:int = 20;
      
      private static const STEP_SIZE_MAX:int = 55;
      
      private var _arrow:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_9190:IStaticBitmapWrapperWindow;
      
      private var _onFinish:Function;
      
      private var _startTime:int;
      
      private var _stepBeginTime:int;
      
      private var _SafeStr_7344:int;
      
      private var _SafeStr_7596:int;
      
      private var _animationTime:int;
      
      private var _shakeLastTime:int;
      
      private var _SafeStr_6799:Timer;
      
      private var _SafeStr_7530:Boolean = false;
      
      private var _SafeStr_9971:int;
      
      private var _SafeStr_10016:int;
      
      private var _SafeStr_7961:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      public function RecyclerEngineAnimator(param1:IStaticBitmapWrapperWindow, param2:IStaticBitmapWrapperWindow, param3:Function)
      {
         super();
         _arrow = param1;
         _SafeStr_9190 = param2;
         _SafeStr_9971 = param2.x;
         _SafeStr_10016 = param2.y;
         _onFinish = param3;
         setRotation(0);
      }
      
      private static function rand(param1:int, param2:int) : int
      {
         return param1 + Math.random() * (param2 - param1);
      }
      
      public function start(param1:Boolean = false) : void
      {
         stopTimer();
         _SafeStr_7530 = false;
         _SafeStr_7961 = param1;
         _startTime = getTimer();
         setRotation(0);
         setShake(0,0);
         nextStep(false,true);
         startTimer();
      }
      
      public function stop() : void
      {
         stopTimer();
         setShake(0,0);
         _SafeStr_7530 = false;
      }
      
      public function reset() : void
      {
         stopTimer();
         _SafeStr_7530 = true;
         _SafeStr_7344 = _arrow.rotation;
         setRotation(_SafeStr_7344 % 360);
         _SafeStr_7596 = 0;
         _stepBeginTime = getTimer();
         _animationTime = 250;
         setShake(0,0);
         startTimer();
      }
      
      private function startTimer() : void
      {
         _SafeStr_6799 = new Timer(16);
         _SafeStr_6799.addEventListener("timer",onTimerTick);
         _SafeStr_6799.start();
      }
      
      private function stopTimer() : void
      {
         if(_SafeStr_6799)
         {
            _SafeStr_6799.stop();
            _SafeStr_6799.removeEventListener("timer",onTimerTick);
            _SafeStr_6799 = null;
         }
      }
      
      private function setRotation(param1:int) : void
      {
         _arrow.rotation = param1;
         _arrow.invalidate();
      }
      
      private function setShake(param1:int, param2:int) : void
      {
         _SafeStr_9190.x = _SafeStr_9971 + param1;
         _SafeStr_9190.y = _SafeStr_10016 + param2;
      }
      
      private function onTimerTick(param1:TimerEvent) : void
      {
         var _loc2_:int = getTimer();
         var _loc6_:int = _loc2_ - _stepBeginTime;
         var _loc5_:Number = Math.max(0,Math.min(1,_loc6_ / _animationTime));
         var _loc4_:int = (_SafeStr_7596 - _SafeStr_7344) * _loc5_ + _SafeStr_7344;
         setRotation(_loc4_);
         if(isBusy() && _loc2_ > _shakeLastTime + 50)
         {
            _shakeLastTime = _loc2_;
            var _loc3_:int = _SafeStr_7961 ? 24 : 3;
            setShake(rand(-0,0),rand(-0,0));
         }
         if(_loc6_ >= _animationTime)
         {
            if(_SafeStr_7530)
            {
               stopTimer();
               _SafeStr_7530 = false;
            }
            else if(_loc4_ >= 82 && !_SafeStr_7961 && _loc2_ - _startTime > 3000 || _SafeStr_7961 && _loc2_ - _startTime > 5000)
            {
               stopTimer();
               setShake(0,0);
               _onFinish();
            }
            else
            {
               nextStep(_loc4_ >= 68 && _loc2_ - _startTime > 3000 - 300 && !_SafeStr_7961);
            }
         }
      }
      
      private function nextStep(param1:Boolean = false, param2:Boolean = false) : void
      {
         var _loc6_:Number = NaN;
         _SafeStr_7344 = _arrow.rotation;
         _stepBeginTime = getTimer();
         if(param1)
         {
            _SafeStr_7596 = 88;
         }
         else if(_SafeStr_7961)
         {
            _SafeStr_7596 = _SafeStr_7344 - 70;
         }
         else
         {
            var _loc4_:int = getTimer() - _startTime;
            if(_SafeStr_7344 <= -88 + 5)
            {
               var _loc3_:* = false;
            }
            else if(_SafeStr_7344 >= 88 - 5)
            {
               _loc3_ = true;
            }
            else
            {
               _loc6_ = param2 ? 0.2 : 0.35 + 0 * 0.00008;
               _loc3_ = Math.random() > _loc6_;
            }
            var _loc5_:int = 1 * rand(20,55);
            _SafeStr_7596 = Math.max(-88,Math.min(88,_SafeStr_7344 + 0));
         }
         _animationTime = _SafeStr_7961 ? 20 : rand(400,200);
      }
      
      public function isBusy() : Boolean
      {
         return _SafeStr_6799 != null && !_SafeStr_7530;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         stopTimer();
         _arrow = null;
         _onFinish = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7344 = "_-P1N"
 * @identifier _SafeStr_7530 = "_-zc"
 * @identifier _SafeStr_7596 = "_-F"
 * @identifier _SafeStr_7961 = "_-v1G"
 * @identifier _SafeStr_9190 = "_-022"
 * @identifier _SafeStr_9971 = "_-I2U"
 * @identifier _SafeStr_10016 = "_-nF"
 * @identifier _SafeStr_10366 = "_-xm"
 * @identifier _SafeStr_10621 = "_-82e"
 * @identifier _SafeStr_10632 = "_-tM"
 * @identifier _SafeStr_10685 = "_-s1C"
 * @identifier _SafeStr_10738 = "_-31F"
 */
