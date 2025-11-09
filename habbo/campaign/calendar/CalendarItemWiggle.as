package com.sulake.habbo.campaign.calendar
{
   import com.sulake.core.window._SafeCls_5959;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CalendarItemWiggle
   {
      
      private static const TIMER_INTERVAL:int = 80;
      
      private static const _SafeStr_10898:int = 10;
      
      private static const _SafeStr_10494:int = 40;
      
      private static const _SafeStr_10595:int = 7;
      
      private var _window:_SafeCls_5959;
      
      private var _SafeStr_6799:Timer;
      
      private var _SafeStr_3136:int;
      
      private var _SafeStr_3574:int;
      
      private var _SafeStr_7876:int;
      
      public function CalendarItemWiggle(param1:_SafeCls_5959)
      {
         super();
         if(!param1)
         {
            return;
         }
         _window = param1;
         _SafeStr_7876 = param1.y;
         param1.y -= 10;
         _SafeStr_3136 = 1;
         _SafeStr_6799 = new Timer(80);
         _SafeStr_6799.addEventListener("timer",onTimerEvent);
         _SafeStr_6799.start();
      }
      
      private function onTimerEvent(param1:TimerEvent) : void
      {
         if(!_window)
         {
            dispose();
         }
         var _loc3_:Number = 10 * ((7 - _SafeStr_3574) / 7);
         var _loc4_:Number = Math.abs(_window.y - _SafeStr_7876) / _loc3_;
         var _loc2_:Number = Math.max(2,Math.sin(_loc4_) * 40) * _SafeStr_3136;
         _window.y += _loc2_;
         if(_SafeStr_3136 > 0)
         {
            if(_window.y > _SafeStr_7876)
            {
               _SafeStr_3136 *= -1;
               _window.y = _SafeStr_7876;
               _SafeStr_3574 = _SafeStr_3574 + 1;
            }
         }
         else if(_window.y <= _SafeStr_7876 - _loc3_)
         {
            _SafeStr_3136 *= -1;
            _window.y = _SafeStr_7876 - _loc3_;
            _SafeStr_3574 = _SafeStr_3574 + 1;
         }
         if(_SafeStr_3574 >= 7)
         {
            dispose();
         }
      }
      
      private function dispose() : void
      {
         _window.y = _SafeStr_7876;
         _window = null;
         _SafeStr_6799.reset();
         _SafeStr_6799 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_3574 = "_-8r"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7876 = "_-92r"
 * @identifier _SafeStr_10494 = "_-Z2"
 * @identifier _SafeStr_10595 = "_-tp"
 * @identifier _SafeStr_10898 = "_-1j"
 */
