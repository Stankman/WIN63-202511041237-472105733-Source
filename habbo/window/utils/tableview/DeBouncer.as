package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class DeBouncer implements _SafeCls_47
   {
      
      private var _SafeStr_8770:int = 0;
      
      private var _tolerateImmediateTimeout:int;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6799:Timer;
      
      private var _callback:Function;
      
      public function DeBouncer(param1:int, param2:int, param3:Function)
      {
         super();
         _tolerateImmediateTimeout = param2;
         this._callback = param3;
         _SafeStr_6799 = new Timer(param1,1);
         _SafeStr_6799.addEventListener("timerComplete",onTimerComplete);
      }
      
      public function trigger() : void
      {
         if(_SafeStr_8770 < getTimer() - _tolerateImmediateTimeout)
         {
            _SafeStr_6799.reset();
            execute();
            return;
         }
         _SafeStr_6799.reset();
         _SafeStr_6799.start();
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         execute();
      }
      
      private function execute() : void
      {
         _SafeStr_8770 = getTimer();
         _callback();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_6799.stop();
         _SafeStr_6799.removeEventListener("timerComplete",execute);
         _SafeStr_6799 = null;
         _callback = null;
         _tolerateImmediateTimeout = 0;
         _SafeStr_8770 = 0;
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
 * @identifier _SafeStr_8770 = "_-Q1N"
 */
