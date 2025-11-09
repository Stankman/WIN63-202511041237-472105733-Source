package com.sulake.core.window.services
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GestureAgentService implements _SafeCls_6374, _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      protected var _SafeStr_7576:Boolean;
      
      protected var _window:_SafeCls_5959;
      
      protected var _SafeStr_6799:Timer;
      
      protected var _SafeStr_2759:uint = 0;
      
      protected var _callback:Function;
      
      protected var _SafeStr_8123:int;
      
      protected var _SafeStr_8273:int;
      
      public function GestureAgentService()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         end(_window);
         _disposed = true;
      }
      
      public function begin(param1:_SafeCls_5959, param2:Function, param3:uint, param4:int, param5:int) : _SafeCls_5959
      {
         _SafeStr_2759 = param3;
         var _loc6_:_SafeCls_5959 = _window;
         if(_window != null)
         {
            end(_window);
         }
         if(param1 && !param1.disposed)
         {
            _window = param1;
            _window.addEventListener("WE_DESTROYED",clientWindowDestroyed);
            _callback = param2;
            _SafeStr_7576 = true;
            _SafeStr_8123 = param4;
            _SafeStr_8273 = param5;
            _SafeStr_6799 = new Timer(40,0);
            _SafeStr_6799.addEventListener("timer",operate);
            _SafeStr_6799.start();
         }
         return _loc6_;
      }
      
      protected function operate(param1:TimerEvent) : void
      {
         _SafeStr_8123 *= 0.75;
         _SafeStr_8273 *= 0.75;
         if(Math.abs(_SafeStr_8123) <= 1 && Math.abs(_SafeStr_8273) <= 1)
         {
            end(_window);
         }
         else if(_callback != null)
         {
            _callback(_SafeStr_8123,_SafeStr_8273);
         }
      }
      
      public function end(param1:_SafeCls_5959) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = _window;
         if(_SafeStr_6799)
         {
            _SafeStr_6799.stop();
            _SafeStr_6799.removeEventListener("timer",operate);
            _SafeStr_6799 = null;
         }
         if(_SafeStr_7576)
         {
            if(_window == param1)
            {
               if(!_window.disposed)
               {
                  _window.removeEventListener("WE_DESTROYED",clientWindowDestroyed);
               }
               _window = null;
               _SafeStr_7576 = false;
            }
         }
         return _loc2_;
      }
      
      private function clientWindowDestroyed(param1:_SafeCls_5966) : void
      {
         end(_window);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6374 = "_-i1u"
 * @identifier _SafeStr_2759 = "_-hJ"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7576 = "_-Nw"
 * @identifier _SafeStr_8123 = "_-PY"
 * @identifier _SafeStr_8273 = "_-R8"
 */
