package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_5959;
   
   public class WindowLinkEvent extends _SafeCls_5966
   {
      
      public static const _SafeStr_10819:String = "WE_LINK";
      
      private static const _SafeStr_8462:Array = [];
      
      private var _SafeStr_2630:String;
      
      public function WindowLinkEvent()
      {
         super();
         _SafeStr_2391 = "WE_LINK";
      }
      
      public static function allocate(param1:String, param2:_SafeCls_5959, param3:_SafeCls_5959) : _SafeCls_5966
      {
         var _loc4_:WindowLinkEvent = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new WindowLinkEvent();
         _loc4_._SafeStr_2630 = param1;
         _loc4_._window = param2;
         _loc4_._SafeStr_7627 = param3;
         _loc4_._SafeStr_6627 = false;
         _loc4_._SafeStr_7936 = _SafeStr_8462;
         return _loc4_;
      }
      
      public function get link() : String
      {
         return _SafeStr_2630;
      }
      
      override public function clone() : _SafeCls_5966
      {
         return allocate(_SafeStr_2630,window,related);
      }
      
      override public function toString() : String
      {
         return "WindowLinkEvent { type: " + _SafeStr_2391 + " link: " + link + " cancelable: " + _SafeStr_7252 + " window: " + _window + " }";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2630 = "_-8W"
 * @identifier _SafeStr_6627 = "_-Sk"
 * @identifier _SafeStr_7252 = "_-L2o"
 * @identifier _SafeStr_7627 = "_-C2O"
 * @identifier _SafeStr_7936 = "_-B6"
 * @identifier _SafeStr_8462 = "_-Ul"
 * @identifier _SafeStr_10819 = "_-8d"
 */
