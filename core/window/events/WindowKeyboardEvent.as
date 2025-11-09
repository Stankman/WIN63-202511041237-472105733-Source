package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_5959;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   
   public class WindowKeyboardEvent extends _SafeCls_5966
   {
      
      public static const _SafeStr_10622:String = "WKE_KEY_UP";
      
      public static const _SafeStr_10537:String = "WKE_KEY_DOWN";
      
      private static const _SafeStr_8462:Array = [];
      
      private var _SafeStr_7983:KeyboardEvent;
      
      public function WindowKeyboardEvent()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:Event, param3:_SafeCls_5959, param4:_SafeCls_5959, param5:Boolean = false) : WindowKeyboardEvent
      {
         var _loc6_:WindowKeyboardEvent = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new WindowKeyboardEvent();
         _loc6_._SafeStr_2391 = param1;
         _loc6_._SafeStr_7983 = param2 as KeyboardEvent;
         _loc6_._window = param3;
         _loc6_._SafeStr_7627 = param4;
         _loc6_._SafeStr_6627 = false;
         _loc6_._SafeStr_7252 = param5;
         _loc6_._SafeStr_7936 = _SafeStr_8462;
         return _loc6_;
      }
      
      public function get charCode() : uint
      {
         return _SafeStr_7983.charCode;
      }
      
      public function get keyCode() : uint
      {
         return _SafeStr_7983.keyCode;
      }
      
      public function get keyLocation() : uint
      {
         return _SafeStr_7983.keyLocation;
      }
      
      public function get altKey() : Boolean
      {
         return _SafeStr_7983.altKey;
      }
      
      public function get shiftKey() : Boolean
      {
         return _SafeStr_7983.shiftKey;
      }
      
      public function get ctrlKey() : Boolean
      {
         return _SafeStr_7983.ctrlKey;
      }
      
      override public function clone() : _SafeCls_5966
      {
         return allocate(_SafeStr_2391,_SafeStr_7983,window,related,cancelable);
      }
      
      override public function toString() : String
      {
         return "WindowKeyboardEvent { type: " + _SafeStr_2391 + " cancelable: " + _SafeStr_7252 + " window: " + _window + " charCode: " + charCode + " }";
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
 * @identifier _SafeStr_7983 = "_-e1p"
 * @identifier _SafeStr_8462 = "_-Ul"
 * @identifier _SafeStr_10537 = "_-y1v"
 * @identifier _SafeStr_10622 = "_-zD"
 */
