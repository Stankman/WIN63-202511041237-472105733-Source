package com.sulake.habbo.window.utils
{
   import _SafePkg_232._SafeCls_993;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class ElementPointerHandler
   {
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_9396:_SafeCls_993;
      
      public function ElementPointerHandler(param1:HabboWindowManagerComponent)
      {
         super();
         _windowManager = param1;
         if(_windowManager.communication != null)
         {
            _SafeStr_9396 = new _SafeCls_993(onElementPointerMessage);
            _windowManager.communication.addHabboConnectionMessageEvent(_SafeStr_9396);
         }
      }
      
      private function onElementPointerMessage(param1:_SafeCls_993) : void
      {
         var _loc2_:String = param1.getParser().key;
         if(_loc2_ == null || _loc2_ == "")
         {
            _windowManager.hideHint();
         }
         else
         {
            _windowManager.showHint(_loc2_);
         }
      }
      
      public function dispose() : void
      {
         if(_windowManager.communication != null)
         {
            _windowManager.communication.removeHabboConnectionMessageEvent(_SafeStr_9396);
         }
         _windowManager = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_993 = "_-rk"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafeStr_9396 = "_-sG"
 */
