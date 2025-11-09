package com.sulake.core.window.motion
{
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.window._SafeCls_5959;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   use namespace friend;
   
   public class _SafeCls_6228
   {
      
      private static var _IS_UPDATING:Boolean;
      
      private static const _SafeStr_7416:Vector.<Motion> = new Vector.<Motion>();
      
      private static const _SafeStr_6874:Vector.<Motion> = new Vector.<Motion>();
      
      private static const _SafeStr_8980:Vector.<Motion> = new Vector.<Motion>();
      
      private static const _TIMER:Timer = new Timer(1000 / _SafeCls_114.instance.displayObjectContainer.stage.frameRate,0);
      
      public function _SafeCls_6228()
      {
         super();
      }
      
      public static function runMotion(param1:Motion) : Motion
      {
         if(_SafeStr_6874.indexOf(param1) == -1 && _SafeStr_7416.indexOf(param1) == -1)
         {
            if(_IS_UPDATING)
            {
               _SafeStr_7416.push(param1);
            }
            else
            {
               _SafeStr_6874.push(param1);
               param1.friend::start();
            }
            startTimer();
         }
         return param1;
      }
      
      public static function removeMotion(param1:Motion) : void
      {
         var _loc2_:int = int(_SafeStr_6874.indexOf(param1));
         if(_loc2_ > -1)
         {
            if(_IS_UPDATING)
            {
               _loc2_ = int(_SafeStr_8980.indexOf(param1));
               if(_loc2_ == -1)
               {
                  _SafeStr_8980.push(param1);
               }
            }
            else
            {
               _SafeStr_6874.splice(_loc2_,1);
               if(param1.running)
               {
                  param1.friend::stop();
               }
               if(_SafeStr_6874.length == 0)
               {
                  stopTimer();
               }
            }
         }
         else
         {
            _loc2_ = int(_SafeStr_7416.indexOf(param1));
            if(_loc2_ > -1)
            {
               _SafeStr_7416.splice(_loc2_,1);
            }
         }
      }
      
      public static function getMotionByTag(param1:String) : Motion
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_6874)
         {
            if(_loc2_.tag == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in _SafeStr_7416)
         {
            if(_loc2_.tag == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getMotionByTarget(param1:_SafeCls_5959) : Motion
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_6874)
         {
            if(_loc2_.target == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in _SafeStr_7416)
         {
            if(_loc2_.target == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getMotionByTagAndTarget(param1:String, param2:_SafeCls_5959) : Motion
      {
         var _loc3_:* = null;
         for each(_loc3_ in _SafeStr_6874)
         {
            if(_loc3_.tag == param1 && _loc3_.target == param2)
            {
               return _loc3_;
            }
         }
         for each(_loc3_ in _SafeStr_7416)
         {
            if(_loc3_.tag == param1 && _loc3_.target == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function get isRunning() : Boolean
      {
         return _TIMER ? _TIMER.running : false;
      }
      
      public static function get isUpdating() : Boolean
      {
         return _IS_UPDATING;
      }
      
      private static function onTick(param1:TimerEvent) : void
      {
         _IS_UPDATING = true;
         var _loc3_:int = getTimer();
         while(true)
         {
            var _loc2_:Motion = _SafeStr_7416.pop();
            if(_loc2_ == null)
            {
               break;
            }
            _SafeStr_6874.push(null);
         }
         while(true)
         {
            _loc2_ = _SafeStr_8980.pop();
            if(_loc2_ == null)
            {
               break;
            }
            _SafeStr_6874.splice(_SafeStr_6874.indexOf(null),1);
            if(null.running)
            {
               null.friend::stop();
            }
         }
         for each(_loc2_ in _SafeStr_6874)
         {
            if(null.running)
            {
               null.friend::tick(_loc3_);
               if(null.complete)
               {
                  removeMotion(null);
               }
            }
            else
            {
               removeMotion(null);
            }
         }
         if(_SafeStr_6874.length == 0)
         {
            stopTimer();
         }
         _IS_UPDATING = false;
      }
      
      private static function startTimer() : void
      {
         if(!_TIMER.running)
         {
            _TIMER.addEventListener("timer",onTick);
            _TIMER.start();
         }
      }
      
      private static function stopTimer() : void
      {
         if(_TIMER.running)
         {
            _TIMER.removeEventListener("timer",onTick);
            _TIMER.stop();
         }
      }
      
      public function getNumRunningMotions(param1:_SafeCls_5959) : int
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in _SafeStr_6874)
         {
            if(_loc3_.target == param1)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6228 = "_-W1e"
 * @identifier _SafeStr_6874 = "_-g1D"
 * @identifier _SafeStr_7416 = "_-XH"
 * @identifier _SafeStr_8980 = "_-z1q"
 */
