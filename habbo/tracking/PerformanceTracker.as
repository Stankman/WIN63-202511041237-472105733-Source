package com.sulake.habbo.tracking
{
   import _SafePkg_296._SafeCls_295;
   import com.sulake.core.utils.debug.GarbageMonitor;
   import flash.external.ExternalInterface;
   import flash.system.Capabilities;
   import flash.system.System;
   import flash.utils.getTimer;
   
   public class PerformanceTracker
   {
      
      private var _SafeStr_3574:int = 0;
      
      private var _SafeStr_7153:Number = 0;
      
      private var _SafeStr_8471:String = "";
      
      private var _SafeStr_3356:String = "";
      
      private var _SafeStr_3456:String = "";
      
      private var _SafeStr_10214:String = "";
      
      private var _SafeStr_10082:Boolean = false;
      
      private var _SafeStr_9350:GarbageMonitor = null;
      
      private var _SafeStr_8556:int = 0;
      
      private var _SafeStr_8653:int = 0;
      
      private var _SafeStr_8701:int = 0;
      
      private var _SafeStr_8886:int = 0;
      
      private var _SafeStr_9708:Number = 0;
      
      private var _habboTracking:HabboTracking;
      
      public function PerformanceTracker(param1:HabboTracking)
      {
         super();
         _habboTracking = param1;
         _SafeStr_3356 = Capabilities.version;
         _SafeStr_3456 = Capabilities.os;
         _SafeStr_10082 = Capabilities.isDebugger;
         try
         {
            _SafeStr_8471 = ExternalInterface.available ? ExternalInterface.call("window.navigator.userAgent.toString") : "unknown";
         }
         catch(e:Error)
         {
         }
         if(_SafeStr_8471 == null)
         {
            _SafeStr_8471 = "unknown";
         }
         _SafeStr_9350 = new GarbageMonitor();
         updateGarbageMonitor();
         _SafeStr_8701 = getTimer();
      }
      
      private static function differenceInPercents(param1:Number, param2:Number) : Number
      {
         if(param1 == param2)
         {
            return 0;
         }
         var _loc4_:* = param1;
         var _loc3_:* = param2;
         if(param2 > param1)
         {
            _loc4_ = param2;
            _loc3_ = param1;
         }
         return 100 * (1 - _loc3_ / _loc4_);
      }
      
      public function get flashVersion() : String
      {
         return _SafeStr_3356;
      }
      
      public function get averageUpdateInterval() : int
      {
         return _SafeStr_7153;
      }
      
      private function updateGarbageMonitor() : Object
      {
         var _loc2_:Object = null;
         var _loc1_:Array = _SafeStr_9350.list;
         if(_loc1_ == null || _loc1_.length == 0)
         {
            _loc2_ = new GarbageTester("tester");
            _SafeStr_9350.insert(_loc2_,"tester");
            return _loc2_;
         }
         return null;
      }
      
      public function update(param1:uint, param2:int) : void
      {
         var _loc7_:Object = null;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         if(isGarbageMonitored)
         {
            _loc7_ = updateGarbageMonitor();
            if(_loc7_ != null)
            {
               _SafeStr_8556 = _SafeStr_8556 + 1;
               _SafeCls_48.log("Garbage collection");
            }
         }
         if(param1 > slowUpdateLimit)
         {
            _SafeStr_8653 = _SafeStr_8653 + 1;
            var _loc8_:Boolean = true;
         }
         else
         {
            _SafeStr_3574 = _SafeStr_3574 + 1;
            if(_SafeStr_3574 <= 1)
            {
               _SafeStr_7153 = param1;
            }
            else
            {
               _loc3_ = _SafeStr_3574;
               _SafeStr_7153 = _SafeStr_7153 * (_loc3_ - 1) / _loc3_ + param1 / _loc3_;
            }
         }
         if(param2 - _SafeStr_8701 > reportInterval * 1000 && _SafeStr_8886 < reportLimit)
         {
            var _loc4_:uint = System.totalMemory;
            _SafeCls_48.log("*** Performance tracker: average frame rate " + 1000 / _SafeStr_7153 + "/s, system memory usage : " + 0 + " bytes");
            var _loc6_:Boolean = true;
            if(useDistribution && _SafeStr_8886 > 0)
            {
               _loc5_ = differenceInPercents(_SafeStr_9708,_SafeStr_7153);
               if(_loc5_ < meanDevianceLimit)
               {
                  _loc6_ = false;
               }
            }
            _SafeStr_8701 = param2;
         }
      }
      
      private function sendReport(param1:int) : void
      {
         var _loc4_:int = param1 / 1000;
         var _loc2_:int = System.totalMemory / 1024;
         _habboTracking.send(new _SafeCls_295(_loc4_,_SafeStr_8471,_SafeStr_3356,_SafeStr_3456,_SafeStr_10214,_SafeStr_10082,_loc2_,-1,_SafeStr_8556,_SafeStr_7153,_SafeStr_8653));
         _SafeStr_8556 = 0;
         _SafeStr_7153 = 0;
         _SafeStr_3574 = 0;
         _SafeStr_8653 = 0;
      }
      
      private function get isGarbageMonitored() : Boolean
      {
         return _habboTracking.getBoolean("monitor.garbage.collection");
      }
      
      private function get slowUpdateLimit() : int
      {
         return _habboTracking.getInteger("performancetest.slowupdatelimit",1000);
      }
      
      private function get reportInterval() : int
      {
         return _habboTracking.getInteger("performancetest.interval",60);
      }
      
      private function get reportLimit() : int
      {
         return _habboTracking.getInteger("performancetest.reportlimit",10);
      }
      
      private function get meanDevianceLimit() : Number
      {
         return _habboTracking.propertyExists("performancetest.distribution.deviancelimit.percent") ? Number(_habboTracking.getProperty("performancetest.distribution.deviancelimit.percent")) : 10;
      }
      
      private function get useDistribution() : Boolean
      {
         return _habboTracking.getBoolean("performancetest.distribution.enabled");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_295 = "_-F2y"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_3356 = "_-Y6"
 * @identifier _SafeStr_3456 = "_-a1C"
 * @identifier _SafeStr_3574 = "_-8r"
 * @identifier _SafeStr_7153 = "_-ax"
 * @identifier _SafeStr_8471 = "_-o1l"
 * @identifier _SafeStr_8556 = "_-U9"
 * @identifier _SafeStr_8653 = "_-W1c"
 * @identifier _SafeStr_8701 = "_-PJ"
 * @identifier _SafeStr_8886 = "_-XU"
 * @identifier _SafeStr_9350 = "_-lw"
 * @identifier _SafeStr_9708 = "_-41j"
 * @identifier _SafeStr_10082 = "_-o1N"
 * @identifier _SafeStr_10214 = "_-C21"
 */
