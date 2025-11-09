package com.sulake.core.runtime.events
{
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.runtime._SafeCls_47;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   [SecureSWF(rename="false")]
   public class EventDispatcherWrapper implements IEventDispatcher, _SafeCls_47
   {
      
      private static const _SafeStr_4148:uint = 0;
      
      private static const _SafeStr_4166:uint = 1;
      
      private static const _SafeStr_4204:uint = 2;
      
      protected var _disposed:Boolean = false;
      
      private var _SafeStr_2272:EventDispatcher;
      
      private var _SafeStr_2169:Dictionary = new Dictionary();
      
      private var _SafeStr_2263:uint;
      
      private var _SafeStr_2293:Error;
      
      public function EventDispatcherWrapper(param1:IEventDispatcher = null)
      {
         super();
         _SafeStr_2272 = new EventDispatcher(param1 ? param1 : this);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get error() : Error
      {
         return _SafeStr_2293;
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc8_:Array = _SafeStr_2169[param1];
         var _loc6_:EventListenerStruct = new EventListenerStruct(param2,param3,param4,param5);
         if(!_loc8_)
         {
            _loc8_ = [_loc6_];
            _SafeStr_2169[param1] = _loc8_;
            _SafeStr_2272.addEventListener(param1,eventProcessor);
         }
         else
         {
            for each(var _loc7_ in _loc8_)
            {
               if(_loc7_.callback == param2 && _loc7_.useCapture == param3)
               {
                  return;
               }
               if(param4 > _loc7_.priority)
               {
                  _loc8_.splice(_loc8_.indexOf(_loc7_),0,_loc6_);
                  return;
               }
            }
            _loc8_.push(_loc6_);
         }
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         if(!_disposed)
         {
            var _loc5_:Array = _SafeStr_2169[param1];
            if(_loc5_)
            {
               var _loc6_:uint = 0;
               for each(var _loc4_ in null)
               {
                  if(_loc4_.callback == param2 && _loc4_.useCapture == param3)
                  {
                     null.splice(0,1);
                     _loc4_.callback = null;
                     if(null.length == 0)
                     {
                        delete _SafeStr_2169[param1];
                        _SafeStr_2272.removeEventListener(param1,eventProcessor);
                     }
                     return;
                  }
                  _loc6_ = 0 + 1;
               }
            }
         }
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         if(!_disposed)
         {
            _SafeStr_2263 = 0;
            _SafeStr_2272.dispatchEvent(param1);
            if(_SafeStr_2263 == 2)
            {
               if(_SafeStr_2293 != null)
               {
                  _SafeCls_114.crash("Error caught when handling " + getQualifiedClassName(param1) + ": " + _SafeStr_2293.message,_SafeStr_2293.errorID,_SafeStr_2293);
               }
               else
               {
                  _SafeCls_114.crash("Error caught when handling " + getQualifiedClassName(param1) + ". No error data available!",0,_SafeStr_2293);
               }
            }
            return _SafeStr_2263 == 0;
         }
         return false;
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _disposed ? false : _SafeStr_2169[param1] != null;
      }
      
      public function callEventListeners(param1:String) : void
      {
         var _loc3_:Array = _SafeStr_2169[param1];
         if(_loc3_)
         {
            for each(var _loc2_ in _loc3_)
            {
               _loc2_.callback(null);
            }
         }
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return _disposed ? false : _SafeStr_2169[param1] != null;
      }
      
      private function eventProcessor(param1:Event) : void
      {
         var _loc4_:Function = null;
         var _loc5_:Array = null;
         var _loc3_:Array = _SafeStr_2169[param1.type];
         if(_loc3_)
         {
            _loc5_ = [];
            for each(var _loc2_ in _loc3_)
            {
               _loc5_.push(_loc2_.callback);
            }
            while(_loc5_.length > 0)
            {
               try
               {
                  _loc4_ = _loc5_.shift();
                  _loc4_(param1);
                  continue;
               }
               catch(e:Error)
               {
                  _SafeCls_48.log(e.getStackTrace());
                  _SafeStr_2263 = 2;
                  _SafeStr_2293 = e;
               }
               return;
            }
         }
         _SafeStr_2263 = param1.isDefaultPrevented() ? 1 : 0;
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
               _SafeStr_2272.removeEventListener(_loc3_,eventProcessor);
            }
            _SafeStr_2169 = null;
            _SafeStr_2272 = null;
            _disposed = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeStr_2169 = "_-r15"
 * @identifier _SafeStr_2263 = "_-32D"
 * @identifier _SafeStr_2272 = "_-M2C"
 * @identifier _SafeStr_2293 = "_-81j"
 * @identifier _SafeStr_4148 = "_-l1h"
 * @identifier _SafeStr_4166 = "_-722"
 * @identifier _SafeStr_4204 = "_-32o"
 */
