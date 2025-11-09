package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_5959;
   
   public class WindowMouseEvent extends _SafeCls_5966
   {
      
      public static const CLICK:String = "WME_CLICK";
      
      public static const DOUBLE_CLICK:String = "WME_DOUBLE_CLICK";
      
      public static const DOWN:String = "WME_DOWN";
      
      public static const MIDDLE_CLICK:String = "WME_MIDDLE_CLICK";
      
      public static const _SafeStr_10400:String = "WME_MIDDLE_DOWN";
      
      public static const _SafeStr_10346:String = "WME_MIDDLE_UP";
      
      public static const MOVE:String = "WME_MOVE";
      
      public static const _SafeStr_10663:String = "WME_OUT";
      
      public static const OVER:String = "WME_OVER";
      
      public static const _SafeStr_10143:String = "WME_UP";
      
      public static const UP_OUTSIDE:String = "WME_UP_OUTSIDE";
      
      public static const _SafeStr_10731:String = "WME_WHEEL";
      
      public static const RIGHT_CLICK:String = "WME_RIGHT_CLICK";
      
      public static const _SafeStr_10522:String = "WME_RIGHT_DOWN";
      
      public static const _SafeStr_10852:String = "WME_RIGHT_UP";
      
      public static const ROLL_OUT:String = "WME_ROLL_OUT";
      
      public static const ROLL_OVER:String = "WME_ROLL_OVER";
      
      public static const HOVERING:String = "WME_HOVERING";
      
      public static const CLICK_AWAY:String = "WME_CLICK_AWAY";
      
      private static const _SafeStr_8462:Array = [];
      
      public var delta:int;
      
      public var localX:Number;
      
      public var localY:Number;
      
      public var stageX:Number;
      
      public var stageY:Number;
      
      public var altKey:Boolean;
      
      public var ctrlKey:Boolean;
      
      public var shiftKey:Boolean;
      
      public var buttonDown:Boolean;
      
      public function WindowMouseEvent()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:_SafeCls_5959, param3:_SafeCls_5959, param4:Number, param5:Number, param6:Number, param7:Number, param8:Boolean, param9:Boolean, param10:Boolean, param11:Boolean, param12:int) : WindowMouseEvent
      {
         var _loc13_:WindowMouseEvent = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new WindowMouseEvent();
         _loc13_._SafeStr_2391 = param1;
         _loc13_._window = param2;
         _loc13_._SafeStr_7627 = param3;
         _loc13_._SafeStr_6627 = false;
         _loc13_._SafeStr_7252 = true;
         _loc13_._SafeStr_7936 = _SafeStr_8462;
         _loc13_.localX = param4;
         _loc13_.localY = param5;
         _loc13_.stageX = param6;
         _loc13_.stageY = param7;
         _loc13_.altKey = param8;
         _loc13_.ctrlKey = param9;
         _loc13_.shiftKey = param10;
         _loc13_.buttonDown = param11;
         _loc13_.delta = param12;
         return _loc13_;
      }
      
      override public function clone() : _SafeCls_5966
      {
         return allocate(_SafeStr_2391,window,related,localX,localY,stageX,stageY,altKey,ctrlKey,shiftKey,buttonDown,delta);
      }
      
      override public function toString() : String
      {
         return "WindowMouseEvent { type: " + _SafeStr_2391 + " cancelable: " + _SafeStr_7252 + " window: " + _window + " localX: " + localX + " localY: " + localY + " }";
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
 * @identifier _SafeStr_10143 = "_-Ap"
 * @identifier _SafeStr_10346 = "_-8H"
 * @identifier _SafeStr_10400 = "_-I1u"
 * @identifier _SafeStr_10522 = "_-Rc"
 * @identifier _SafeStr_10663 = "_-Yh"
 * @identifier _SafeStr_10731 = "_-w1x"
 * @identifier _SafeStr_10852 = "_-Ld"
 */
