package com.sulake.core.window.services
{
   import com.sulake.core.window.components._SafeCls_6021;
   import com.sulake.core.window.utils.*;
   import flash.display.DisplayObject;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.FocusEvent;
   
   public class FocusManager implements _SafeCls_6327
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6782:Stage;
      
      private var _SafeStr_2133:Vector.<_SafeCls_6021> = new Vector.<_SafeCls_6021>();
      
      public function FocusManager(param1:DisplayObject)
      {
         _SafeStr_6782 = param1.stage;
         _SafeStr_6782.addEventListener("activate",onActivateEvent);
         _SafeStr_6782.addEventListener("focusOut",onFocusEvent);
         _SafeStr_6782.addEventListener("keyFocusChange",onFocusEvent);
         _SafeStr_6782.addEventListener("mouseFocusChange",onFocusEvent);
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_6782.removeEventListener("activate",onActivateEvent);
            _SafeStr_6782.removeEventListener("focusOut",onFocusEvent);
            _SafeStr_6782.removeEventListener("keyFocusChange",onFocusEvent);
            _SafeStr_6782.removeEventListener("mouseFocusChange",onFocusEvent);
            _SafeStr_6782 = null;
            _disposed = true;
            _SafeStr_2133 = null;
         }
      }
      
      public function registerFocusWindow(param1:_SafeCls_6021) : void
      {
         if(param1 != null)
         {
            if(_SafeStr_2133.indexOf(param1) == -1)
            {
               _SafeStr_2133.push(param1);
               if(_SafeStr_6782.focus == null)
               {
                  param1.focus();
               }
            }
         }
      }
      
      public function removeFocusWindow(param1:_SafeCls_6021) : void
      {
         if(param1 != null)
         {
            var _loc2_:int = int(_SafeStr_2133.indexOf(param1));
            _SafeStr_2133.splice(0,1);
         }
         if(_SafeStr_6782.focus == null)
         {
            resolveNextFocusTarget();
         }
      }
      
      private function resolveNextFocusTarget() : _SafeCls_6021
      {
         var _loc1_:_SafeCls_6021 = null;
         var _loc2_:uint = _SafeStr_2133.length;
         while(_loc2_-- != 0)
         {
            _loc1_ = _SafeStr_2133[_loc2_] as _SafeCls_6021;
            if(!_loc1_.disposed)
            {
               _loc1_.focus();
               break;
            }
            _SafeStr_2133.splice(_loc2_,1);
         }
         return _loc1_;
      }
      
      private function onActivateEvent(param1:Event) : void
      {
         if(_SafeStr_6782.focus == null)
         {
            resolveNextFocusTarget();
         }
      }
      
      private function onFocusEvent(param1:FocusEvent) : void
      {
         if(_SafeStr_6782.focus == null)
         {
            resolveNextFocusTarget();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6021 = "_-11X"
 * @identifier _SafeCls_6327 = "_-01v"
 * @identifier _SafeStr_2133 = "_-B0"
 * @identifier _SafeStr_6782 = "_-S1w"
 */
