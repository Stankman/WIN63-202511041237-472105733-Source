package com.sulake.core.utils
{
   import com.sulake.core._SafeCls_114;
   import flash.system.System;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class _SafeCls_1911
   {
      
      private static var _SafeStr_2411:uint = 300;
      
      private static var _SafeStr_2405:uint = 400;
      
      private static var _SafeStr_2276:uint = 60000;
      
      private static var _SafeStr_2202:Boolean = false;
      
      public function _SafeCls_1911()
      {
         super();
      }
      
      public static function get softPurgeTriggerMegaBytes() : uint
      {
         return _SafeStr_2411;
      }
      
      public static function set softPurgeTriggerMegaBytes(param1:uint) : void
      {
         _SafeStr_2411 = param1;
      }
      
      public static function get hardPurgeTriggerMegaBytes() : uint
      {
         return _SafeStr_2405;
      }
      
      public static function set hardPurgeTriggerMegaBytes(param1:uint) : void
      {
         _SafeStr_2405 = Math.max(param1,_SafeStr_2411);
      }
      
      public static function get frequencyMilliSeconds() : uint
      {
         return _SafeStr_2276;
      }
      
      public static function set frequencyMilliSeconds(param1:uint) : void
      {
         _SafeStr_2276 = param1;
      }
      
      public static function get isRunning() : Boolean
      {
         return _SafeStr_2202;
      }
      
      protected static function get isMemoryDataAvailable() : Boolean
      {
         return _SafeCls_2018.majorVersion > 10 || _SafeCls_2018.majorVersion == 10 && _SafeCls_2018.majorRevision >= 1;
      }
      
      public static function start() : void
      {
         if(!_SafeStr_2202)
         {
            if(!isMemoryDataAvailable)
            {
               _SafeStr_2276 *= 2;
               _SafeStr_2411 = 0;
               _SafeStr_2405 = 2147483647;
            }
            setTimeout(onInterval,_SafeStr_2276);
            _SafeStr_2202 = true;
         }
      }
      
      public static function stop() : void
      {
         if(_SafeStr_2202)
         {
            _SafeStr_2202 = false;
         }
      }
      
      public static function trigger() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc1_:Object = System;
         var _loc4_:Number = isMemoryDataAvailable ? (_loc1_.totalMemory - _loc1_.freeMemory) / 1024 / 1024 : softPurgeTriggerMegaBytes + 1;
         if(_loc4_ > softPurgeTriggerMegaBytes)
         {
            _loc2_ = getTimer();
            _SafeCls_114.purge();
            _loc3_ = isMemoryDataAvailable ? (_loc1_.totalMemory - _loc1_.freeMemory) / 1024 / 1024 : 0;
            if(_loc3_ > _SafeStr_2405)
            {
               triggerGC();
            }
         }
      }
      
      public static function triggerGC() : void
      {
         System.pauseForGCIfCollectionImminent(0.25);
      }
      
      private static function onInterval() : void
      {
         if(_SafeStr_2202)
         {
            trigger();
            setTimeout(onInterval,_SafeStr_2276);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeCls_1911 = "_-A2"
 * @identifier _SafeCls_2018 = "_-h1d"
 * @identifier _SafeStr_2202 = "_-A1C"
 * @identifier _SafeStr_2276 = "_-l14"
 * @identifier _SafeStr_2405 = "_-4x"
 * @identifier _SafeStr_2411 = "_-SR"
 */
