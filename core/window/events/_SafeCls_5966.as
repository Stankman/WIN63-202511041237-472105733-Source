package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_5959;
   
   public class _SafeCls_5966
   {
      
      public static const _SafeStr_10756:String = "WE_DESTROY";
      
      public static const _SafeStr_10439:String = "WE_DESTROYED";
      
      public static const _SafeStr_10949:String = "WE_OPEN";
      
      public static const _SafeStr_10602:String = "WE_OPENED";
      
      public static const _SafeStr_10936:String = "WE_CLOSE";
      
      public static const _SafeStr_10966:String = "WE_CLOSED";
      
      public static const WINDOW_EVENT_FOCUS:String = "WE_FOCUS";
      
      public static const _SafeStr_10874:String = "WE_FOCUSED";
      
      public static const WINDOW_EVENT_UNFOCUS:String = "WE_UNFOCUS";
      
      public static const _SafeStr_10643:String = "WE_UNFOCUSED";
      
      public static const _SafeStr_10348:String = "WE_ACTIVATE";
      
      public static const _SafeStr_10965:String = "WE_ACTIVATED";
      
      public static const _SafeStr_10526:String = "WE_DEACTIVATE";
      
      public static const _SafeStr_10403:String = "WE_DEACTIVATED";
      
      public static const _SafeStr_10358:String = "WE_SELECT";
      
      public static const _SafeStr_10977:String = "WE_SELECTED";
      
      public static const _SafeStr_10648:String = "WE_UNSELECT";
      
      public static const _SafeStr_10597:String = "WE_UNSELECTED";
      
      public static const WINDOW_EVENT_LOCK:String = "WE_LOCK";
      
      public static const _SafeStr_10751:String = "WE_LOCKED";
      
      public static const WINDOW_EVENT_UNLOCK:String = "WE_UNLOCK";
      
      public static const _SafeStr_10428:String = "WE_UNLOCKED";
      
      public static const _SafeStr_10349:String = "WE_ENABLE";
      
      public static const _SafeStr_10668:String = "WE_ENABLED";
      
      public static const _SafeStr_11014:String = "WE_DISABLE";
      
      public static const _SafeStr_10511:String = "WE_DISABLED";
      
      public static const _SafeStr_10295:String = "WE_RELOCATE";
      
      public static const _SafeStr_10889:String = "WE_RELOCATED";
      
      public static const _SafeStr_10611:String = "WE_RESIZE";
      
      public static const _SafeStr_10565:String = "WE_RESIZED";
      
      public static const _SafeStr_10921:String = "WE_MINIMIZE";
      
      public static const _SafeStr_10926:String = "WE_MINIMIZED";
      
      public static const _SafeStr_10375:String = "WE_MAXIMIZE";
      
      public static const _SafeStr_10372:String = "WE_MAXIMIZED";
      
      public static const WINDOW_EVENT_RESTORE:String = "WE_RESTORE";
      
      public static const _SafeStr_10959:String = "WE_RESTORED";
      
      public static const _SafeStr_10644:String = "WE_EXPANDED";
      
      public static const _SafeStr_10956:String = "WE_COLLAPSE";
      
      public static const _SafeStr_10268:String = "WE_CHILD_ADDED";
      
      public static const _SafeStr_10564:String = "WE_CHILD_REMOVED";
      
      public static const _SafeStr_10761:String = "WE_CHILD_RELOCATED";
      
      public static const _SafeStr_10476:String = "WE_CHILD_RESIZED";
      
      public static const _SafeStr_10988:String = "WE_CHILD_ACTIVATED";
      
      public static const _SafeStr_10865:String = "WE_CHILD_VISIBILITY";
      
      public static const _SafeStr_10394:String = "WE_PARENT_ADDED";
      
      public static const _SafeStr_10576:String = "WE_PARENT_REMOVED";
      
      public static const _SafeStr_10474:String = "WE_PARENT_RELOCATED";
      
      public static const _SafeStr_10809:String = "WE_PARENT_RESIZED";
      
      public static const _SafeStr_10530:String = "WE_PARENT_ACTIVATED";
      
      public static const _SafeStr_10558:String = "WE_OK";
      
      public static const _SafeStr_10279:String = "WE_CANCEL";
      
      public static const WINDOW_EVENT_CHANGE:String = "WE_CHANGE";
      
      public static const _SafeStr_10277:String = "WE_SCROLL";
      
      public static const UNKNOWN:String = "";
      
      private static const _SafeStr_8462:Array = [];
      
      protected var _SafeStr_2391:String;
      
      protected var _window:_SafeCls_5959;
      
      protected var _SafeStr_7627:_SafeCls_5959;
      
      protected var _SafeStr_7536:Boolean;
      
      protected var _SafeStr_7252:Boolean;
      
      protected var _SafeStr_6627:Boolean;
      
      protected var _SafeStr_7936:Array;
      
      public function _SafeCls_5966()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:_SafeCls_5959, param3:_SafeCls_5959, param4:Boolean = false) : _SafeCls_5966
      {
         var _loc5_:_SafeCls_5966 = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new _SafeCls_5966();
         _loc5_._SafeStr_2391 = param1;
         _loc5_._window = param2;
         _loc5_._SafeStr_7627 = param3;
         _loc5_._SafeStr_7252 = param4;
         _loc5_._SafeStr_6627 = false;
         _loc5_._SafeStr_7936 = _SafeStr_8462;
         return _loc5_;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get target() : _SafeCls_5959
      {
         return _window;
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      public function get related() : _SafeCls_5959
      {
         return _SafeStr_7627;
      }
      
      public function get cancelable() : Boolean
      {
         return _SafeStr_7252;
      }
      
      public function recycle() : void
      {
         if(_SafeStr_6627)
         {
            throw new Error("Event already recycled!");
         }
         _window = _SafeStr_7627 = null;
         _SafeStr_6627 = true;
         _SafeStr_7536 = false;
         _SafeStr_7936.push(this);
      }
      
      public function clone() : _SafeCls_5966
      {
         return allocate(_SafeStr_2391,window,related,cancelable);
      }
      
      public function preventDefault() : void
      {
         preventWindowOperation();
      }
      
      public function isDefaultPrevented() : Boolean
      {
         return _SafeStr_7536;
      }
      
      public function preventWindowOperation() : void
      {
         if(cancelable)
         {
            _SafeStr_7536 = true;
            return;
         }
         throw new Error("Attempted to prevent window operation that is not cancelable!");
      }
      
      public function isWindowOperationPrevented() : Boolean
      {
         return _SafeStr_7536;
      }
      
      public function stopPropagation() : void
      {
         _SafeStr_7536 = true;
      }
      
      public function stopImmediatePropagation() : void
      {
         _SafeStr_7536 = true;
      }
      
      public function toString() : String
      {
         return "WindowEvent { type: " + _SafeStr_2391 + " cancelable: " + _SafeStr_7252 + " window: " + _window + " }";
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
 * @identifier _SafeStr_7536 = "_-P1y"
 * @identifier _SafeStr_7627 = "_-C2O"
 * @identifier _SafeStr_7936 = "_-B6"
 * @identifier _SafeStr_8462 = "_-Ul"
 * @identifier _SafeStr_10268 = "_-Ub"
 * @identifier _SafeStr_10277 = "_-m13"
 * @identifier _SafeStr_10279 = "_-o1C"
 * @identifier _SafeStr_10295 = "_-I6"
 * @identifier _SafeStr_10348 = "_-O1g"
 * @identifier _SafeStr_10349 = "_-62x"
 * @identifier _SafeStr_10358 = "_-71s"
 * @identifier _SafeStr_10372 = "_-21O"
 * @identifier _SafeStr_10375 = "_-I2h"
 * @identifier _SafeStr_10394 = "_-K1f"
 * @identifier _SafeStr_10403 = "_-51f"
 * @identifier _SafeStr_10428 = "_-4P"
 * @identifier _SafeStr_10439 = "_-V1H"
 * @identifier _SafeStr_10474 = "_-Lj"
 * @identifier _SafeStr_10476 = "_-p3"
 * @identifier _SafeStr_10511 = "_-h9"
 * @identifier _SafeStr_10526 = "_-GZ"
 * @identifier _SafeStr_10530 = "_-XW"
 * @identifier _SafeStr_10558 = "_-Mi"
 * @identifier _SafeStr_10564 = "_-f1A"
 * @identifier _SafeStr_10565 = "_-71w"
 * @identifier _SafeStr_10576 = "_-wv"
 * @identifier _SafeStr_10597 = "_-nG"
 * @identifier _SafeStr_10602 = "_-jM"
 * @identifier _SafeStr_10611 = "_-F21"
 * @identifier _SafeStr_10643 = "_-yA"
 * @identifier _SafeStr_10644 = "_-R16"
 * @identifier _SafeStr_10648 = "_-B3"
 * @identifier _SafeStr_10668 = "_-gp"
 * @identifier _SafeStr_10751 = "_-t1I"
 * @identifier _SafeStr_10756 = "_-41Q"
 * @identifier _SafeStr_10761 = "_-J11"
 * @identifier _SafeStr_10809 = "_-U1B"
 * @identifier _SafeStr_10865 = "_-KU"
 * @identifier _SafeStr_10874 = "_-F2N"
 * @identifier _SafeStr_10889 = "_-s1e"
 * @identifier _SafeStr_10921 = "_-sS"
 * @identifier _SafeStr_10926 = "_-oF"
 * @identifier _SafeStr_10936 = "_-z1E"
 * @identifier _SafeStr_10949 = "_-x1L"
 * @identifier _SafeStr_10956 = "_-02z"
 * @identifier _SafeStr_10959 = "_-g1Q"
 * @identifier _SafeStr_10965 = "_-t1G"
 * @identifier _SafeStr_10966 = "_-rn"
 * @identifier _SafeStr_10977 = "_-C1G"
 * @identifier _SafeStr_10988 = "_-B5"
 * @identifier _SafeStr_11014 = "_-h1w"
 */
