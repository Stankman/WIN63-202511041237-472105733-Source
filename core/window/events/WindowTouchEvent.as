package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_5959;
   
   public class WindowTouchEvent extends _SafeCls_5966
   {
      
      public static const WINDOW_EVENT_TOUCH_BEGIN:String = "WTE_BEGIN";
      
      public static const _SafeStr_10849:String = "WTE_END";
      
      public static const WINDOW_EVENT_TOUCH_MOVE:String = "WTE_MOVE";
      
      public static const _SafeStr_10413:String = "WTE_OUT";
      
      public static const WINDOW_EVENT_TOUCH_OVER:String = "WTE_OVER";
      
      public static const _SafeStr_10661:String = "WTE_ROLL_OUT";
      
      public static const WINDOW_EVENT_TOUCH_ROLL_OVER:String = "WTE_ROLL_OVER";
      
      public static const _SafeStr_10448:String = "WTE_TAP";
      
      private static const _SafeStr_8462:Array = [];
      
      public var localX:Number;
      
      public var localY:Number;
      
      public var stageX:Number;
      
      public var stageY:Number;
      
      public var altKey:Boolean;
      
      public var ctrlKey:Boolean;
      
      public var shiftKey:Boolean;
      
      public var _SafeStr_10153:Number;
      
      public var sizeX:Number;
      
      public var sizeY:Number;
      
      public function WindowTouchEvent()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:_SafeCls_5959, param3:_SafeCls_5959, param4:Number, param5:Number, param6:Number, param7:Number, param8:Number, param9:Number, param10:Number, param11:Boolean, param12:Boolean, param13:Boolean) : WindowTouchEvent
      {
         var _loc14_:WindowTouchEvent = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new WindowTouchEvent();
         _loc14_._SafeStr_2391 = param1;
         _loc14_._window = param2;
         _loc14_._SafeStr_7627 = param3;
         _loc14_._SafeStr_6627 = false;
         _loc14_._SafeStr_7936 = _SafeStr_8462;
         _loc14_.sizeX = param6;
         _loc14_.sizeY = param7;
         _loc14_.localX = param4;
         _loc14_.localY = param5;
         _loc14_.stageX = param8;
         _loc14_.stageY = param9;
         _loc14_._SafeStr_10153 = param10;
         _loc14_.altKey = param11;
         _loc14_.ctrlKey = param12;
         _loc14_.shiftKey = param13;
         return _loc14_;
      }
      
      override public function clone() : _SafeCls_5966
      {
         return allocate(_SafeStr_2391,window,related,localX,localY,sizeX,sizeY,stageX,stageY,_SafeStr_10153,altKey,ctrlKey,shiftKey);
      }
      
      override public function toString() : String
      {
         return "WindowTouchEvent { type: " + _SafeStr_2391 + " cancelable: " + _SafeStr_7252 + " window: " + _window + " localX: " + localX + " localY: " + localY + " }";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_6627 = "_-Sk"
 * @identifier _SafeStr_7252 = "_-L2o"
 * @identifier _SafeStr_7627 = "_-C2O"
 * @identifier _SafeStr_7936 = "_-B6"
 * @identifier _SafeStr_8462 = "_-Ul"
 * @identifier _SafeStr_10153 = "_-x1f"
 * @identifier _SafeStr_10413 = "_-q1"
 * @identifier _SafeStr_10448 = "_-S1a"
 * @identifier _SafeStr_10661 = "_-rK"
 * @identifier _SafeStr_10849 = "_-l1d"
 */
