package com.sulake.core.window.utils
{
   import com.sulake.core.window.IInputEventTracker;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.graphics._SafeCls_5970;
   
   public class EventProcessorState
   {
      
      public var renderer:_SafeCls_5970;
      
      public var desktop:_SafeCls_6080;
      
      public var _SafeStr_8752:_SafeCls_5959;
      
      public var lastClickTarget:_SafeCls_5959;
      
      public var lastMouseDownTarget:_SafeCls_5959;
      
      public var _SafeStr_9685:_SafeCls_5959;
      
      public var eventTrackers:Vector.<IInputEventTracker>;
      
      public function EventProcessorState(param1:_SafeCls_5970, param2:_SafeCls_6080, param3:_SafeCls_5959, param4:_SafeCls_5959, param5:_SafeCls_5959, param6:_SafeCls_5959, param7:Vector.<IInputEventTracker>)
      {
         super();
         this.renderer = param1;
         this.desktop = param2;
         this._SafeStr_8752 = param3;
         this.lastClickTarget = param4;
         this.lastMouseDownTarget = param5;
         this._SafeStr_9685 = param6;
         this.eventTrackers = param7;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5970 = "_-41D"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeStr_8752 = "_-M2N"
 * @identifier _SafeStr_9685 = "_-g1p"
 */
