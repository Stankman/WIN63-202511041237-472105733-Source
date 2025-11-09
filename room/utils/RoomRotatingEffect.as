package com.sulake.room.utils
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class RoomRotatingEffect
   {
      
      public static const STATE_NOT_INITIALIZED:int = 0;
      
      public static const STATE_START_DELAY:int = 1;
      
      public static const STATE_RUNNING:int = 2;
      
      public static const STATE_OVER:int = 3;
      
      private static var _SafeStr_2288:int = 0;
      
      private static var _SafeStr_8715:Boolean = false;
      
      private static var _SafeStr_8959:Number;
      
      private static var _SafeStr_9815:int = 0;
      
      private static var _SafeStr_8608:int = 20000;
      
      private static var _SafeStr_8962:int = 5000;
      
      private static var _SafeStr_7427:Timer;
      
      public function RoomRotatingEffect()
      {
         super();
      }
      
      public static function init(param1:int, param2:int) : void
      {
         _SafeStr_8959 = 0;
         _SafeStr_8608 = param1;
         _SafeStr_8962 = param2;
         _SafeStr_9815 = getTimer();
         _SafeStr_2288 = 1;
      }
      
      public static function turnVisualizationOn() : void
      {
         if(_SafeStr_2288 == 0 || _SafeStr_2288 == 3)
         {
            return;
         }
         if(_SafeStr_7427 == null || !_SafeStr_7427.running)
         {
            _SafeStr_7427 = new Timer(_SafeStr_8962,1);
            _SafeStr_7427.addEventListener("timerComplete",turnVisualizationOff);
            _SafeStr_7427.start();
         }
         var _loc1_:int = getTimer() - _SafeStr_9815;
         if(_loc1_ > _SafeStr_8608 + _SafeStr_8962)
         {
            _SafeStr_2288 = 3;
            return;
         }
         _SafeStr_8715 = true;
         if(_loc1_ < _SafeStr_8608)
         {
            _SafeStr_2288 = 1;
            return;
         }
         _SafeStr_2288 = 2;
         _SafeStr_8959 = (_loc1_ - _SafeStr_8608) / _SafeStr_8962;
      }
      
      public static function turnVisualizationOff(param1:TimerEvent) : void
      {
         _SafeStr_8715 = false;
         _SafeStr_7427.stop();
         _SafeStr_7427.removeEventListener("timerComplete",turnVisualizationOff);
         _SafeStr_7427 = null;
      }
      
      public static function isVisualizationOn() : Boolean
      {
         return _SafeStr_8715 && isRunning();
      }
      
      private static function isRunning() : Boolean
      {
         if(_SafeStr_2288 == 1 || _SafeStr_2288 == 2)
         {
            return true;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_7427 = "_-X18"
 * @identifier _SafeStr_8608 = "_-zA"
 * @identifier _SafeStr_8715 = "_-c14"
 * @identifier _SafeStr_8959 = "_-61S"
 * @identifier _SafeStr_8962 = "_-v1R"
 * @identifier _SafeStr_9815 = "_-i1b"
 */
