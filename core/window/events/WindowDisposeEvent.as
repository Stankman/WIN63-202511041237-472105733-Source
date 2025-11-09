package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_5959;
   
   public class WindowDisposeEvent extends _SafeCls_5966
   {
      
      public static const _SafeStr_10414:String = "WINDOW_DISPOSE_EVENT";
      
      private static const _SafeStr_8462:Array = [];
      
      public function WindowDisposeEvent()
      {
         super();
         _SafeStr_2391 = "WINDOW_DISPOSE_EVENT";
      }
      
      public static function allocate(param1:_SafeCls_5959) : WindowDisposeEvent
      {
         var _loc2_:WindowDisposeEvent = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new WindowDisposeEvent();
         _loc2_._window = param1;
         _loc2_._SafeStr_6627 = false;
         _loc2_._SafeStr_7936 = _SafeStr_8462;
         return _loc2_;
      }
      
      override public function clone() : _SafeCls_5966
      {
         return allocate(window);
      }
      
      override public function toString() : String
      {
         return "WindowDisposeEvent { type: " + _SafeStr_2391 + " window: " + _window + " }";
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
 * @identifier _SafeStr_7936 = "_-B6"
 * @identifier _SafeStr_8462 = "_-Ul"
 * @identifier _SafeStr_10414 = "_-zd"
 */
