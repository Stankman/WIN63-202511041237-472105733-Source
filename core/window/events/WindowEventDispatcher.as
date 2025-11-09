package com.sulake.core.window.events
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventListenerStruct;
   import com.sulake.core.window._SafeCls_5959;
   import flash.utils.Dictionary;
   
   public class WindowEventDispatcher implements _SafeCls_47
   {
      
      private static const _SafeStr_4148:uint = 0;
      
      private static const _SafeStr_4166:uint = 1;
      
      private static const _SafeStr_4204:uint = 2;
      
      protected var _disposed:Boolean = false;
      
      private var _SafeStr_2169:Dictionary = new Dictionary();
      
      private var _SafeStr_2263:uint;
      
      private var _SafeStr_2293:Error;
      
      public function WindowEventDispatcher(param1:_SafeCls_5959)
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get error() : Error
      {
         return _SafeStr_2293;
      }
      
      public function addEventListener(param1:String, param2:Function, param3:int = 0) : void
      {
         var _loc6_:Array = _SafeStr_2169[param1];
         var _loc4_:EventListenerStruct = new EventListenerStruct(param2,false,param3);
         if(!_loc6_)
         {
            _loc6_ = [_loc4_];
            _SafeStr_2169[param1] = _loc6_;
         }
         else
         {
            for each(var _loc5_ in _loc6_)
            {
               if(_loc5_.callback == param2)
               {
                  return;
               }
               if(param3 > _loc5_.priority)
               {
                  _loc6_.splice(_loc6_.indexOf(_loc5_),0,_loc4_);
                  return;
               }
            }
            _loc6_.push(_loc4_);
         }
      }
      
      public function removeEventListener(param1:String, param2:Function) : void
      {
         if(!_disposed)
         {
            var _loc4_:Array = _SafeStr_2169[param1];
            if(_loc4_)
            {
               var _loc5_:uint = 0;
               for each(var _loc3_ in null)
               {
                  if(_loc3_.callback == param2)
                  {
                     null.splice(0,1);
                     _loc3_.callback = null;
                     if(null.length == 0)
                     {
                        delete _SafeStr_2169[param1];
                     }
                     return;
                  }
                  _loc5_ = 0 + 1;
               }
            }
         }
      }
      
      public function dispatchEvent(param1:_SafeCls_5966) : Boolean
      {
         if(!_disposed)
         {
            _SafeStr_2263 = 0;
            var _loc3_:Array = _SafeStr_2169[param1.type];
            _SafeStr_2263 = param1.isDefaultPrevented() ? 1 : 0;
            return _SafeStr_2263 == 0;
         }
         return false;
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _disposed ? false : _SafeStr_2169[param1] != null;
      }
      
      public function dispose() : void
      {
         var _loc2_:Array = null;
         if(!_disposed)
         {
            for(var _loc3_ in _SafeStr_2169)
            {
               _loc2_ = _SafeStr_2169[_loc3_] as Array;
               for each(var _loc1_ in _loc2_)
               {
                  _loc1_.callback = null;
               }
               delete _SafeStr_2169[_loc3_];
            }
            _SafeStr_2169 = null;
            _disposed = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2169 = "_-r15"
 * @identifier _SafeStr_2263 = "_-32D"
 * @identifier _SafeStr_2293 = "_-81j"
 * @identifier _SafeStr_4148 = "_-l1h"
 * @identifier _SafeStr_4166 = "_-722"
 * @identifier _SafeStr_4204 = "_-32o"
 */
