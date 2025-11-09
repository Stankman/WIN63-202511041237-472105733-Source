package com.sulake.habbo.utils.animation
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class DelayedCall extends EventDispatcher implements _SafeCls_100
   {
      
      private static var _SafeStr_2808:Vector.<DelayedCall> = new Vector.<DelayedCall>(0);
      
      private var mCurrentTime:Number;
      
      private var mTotalTime:Number;
      
      private var _SafeStr_2796:Function;
      
      private var _SafeStr_2511:Array;
      
      private var _SafeStr_2187:int;
      
      public function DelayedCall(param1:Function, param2:Number, param3:Array = null)
      {
         super();
         reset(param1,param2,param3);
      }
      
      internal static function fromPool(param1:Function, param2:Number, param3:Array = null) : DelayedCall
      {
         if(_SafeStr_2808.length)
         {
            return _SafeStr_2808.pop().reset(param1,param2,param3);
         }
         return new DelayedCall(param1,param2,param3);
      }
      
      internal static function toPool(param1:DelayedCall) : void
      {
         param1._SafeStr_2796 = null;
         param1._SafeStr_2511 = null;
         param1.removeEventListeners();
         _SafeStr_2808.push(param1);
      }
      
      public function reset(param1:Function, param2:Number, param3:Array = null) : DelayedCall
      {
         mCurrentTime = 0;
         mTotalTime = Math.max(param2,0.0001);
         _SafeStr_2796 = param1;
         _SafeStr_2511 = param3;
         _SafeStr_2187 = 1;
         return this;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:Function = null;
         var _loc3_:Array = null;
         var _loc4_:Number = mCurrentTime;
         mCurrentTime += param1;
         if(mCurrentTime > mTotalTime)
         {
            mCurrentTime = mTotalTime;
         }
         if(_loc4_ < mTotalTime && mCurrentTime >= mTotalTime)
         {
            if(_SafeStr_2187 == 0 || _SafeStr_2187 > 1)
            {
               _SafeStr_2796.apply(null,_SafeStr_2511);
               if(_SafeStr_2187 > 0)
               {
                  _SafeStr_2187 -= 1;
               }
               mCurrentTime = 0;
               advanceTime(_loc4_ + param1 - mTotalTime);
            }
            else
            {
               _loc2_ = _SafeStr_2796;
               _loc3_ = _SafeStr_2511;
               dispatchEvent(new Event("REMOVE_FROM_JUGGLER"));
               _loc2_.apply(null,_loc3_);
            }
         }
      }
      
      public function complete() : void
      {
         var _loc1_:Number = mTotalTime - mCurrentTime;
         if(_loc1_ > 0)
         {
            advanceTime(_loc1_);
         }
      }
      
      public function get isComplete() : Boolean
      {
         return _SafeStr_2187 == 1 && mCurrentTime >= mTotalTime;
      }
      
      public function get totalTime() : Number
      {
         return mTotalTime;
      }
      
      public function get currentTime() : Number
      {
         return mCurrentTime;
      }
      
      public function get repeatCount() : int
      {
         return _SafeStr_2187;
      }
      
      public function set repeatCount(param1:int) : void
      {
         _SafeStr_2187 = param1;
      }
      
      private function removeEventListeners() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_100 = "_-D12"
 * @identifier _SafeStr_2187 = "_-iq"
 * @identifier _SafeStr_2511 = "_-3R"
 * @identifier _SafeStr_2796 = "_-O2D"
 * @identifier _SafeStr_2808 = "_-621"
 */
