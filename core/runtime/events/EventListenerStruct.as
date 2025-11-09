package com.sulake.core.runtime.events
{
   import flash.utils.Dictionary;
   
   public class EventListenerStruct
   {
      
      private var _SafeStr_2165:Dictionary;
      
      public var useCapture:Boolean;
      
      public var priority:int;
      
      public var useWeakReference:Boolean;
      
      public function EventListenerStruct(param1:Function, param2:Boolean = false, param3:int = 0, param4:Boolean = false)
      {
         super();
         _SafeStr_2165 = new Dictionary(param4);
         this.callback = param1;
         this.useCapture = param2;
         this.priority = param3;
         this.useWeakReference = param4;
      }
      
      public function set callback(param1:Function) : void
      {
         for(var _loc2_ in _SafeStr_2165)
         {
            delete _SafeStr_2165[_loc2_];
         }
         _SafeStr_2165[param1] = null;
      }
      
      public function get callback() : Function
      {
         var _loc3_:int = 0;
         var _loc2_:Dictionary = _SafeStr_2165;
         for(var _loc1_ in _loc2_)
         {
            return _loc1_ as Function;
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2165 = "_-o1q"
 */
