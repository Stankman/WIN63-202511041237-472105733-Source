package com.sulake.habbo.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.IIconWindow;
   import flash.events.Event;
   import flash.utils.Timer;
   
   public class LoadingIcon implements _SafeCls_47
   {
      
      private static const FRAMES:Array = [23,24,25,26];
      
      private var _SafeStr_6799:Timer = new Timer(160);
      
      private var _icon:IIconWindow;
      
      private var _SafeStr_7975:int;
      
      public function LoadingIcon()
      {
         super();
         _SafeStr_6799.addEventListener("timer",onTimer);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6799)
         {
            _SafeStr_6799.removeEventListener("timer",onTimer);
            _SafeStr_6799.stop();
            _SafeStr_6799 = null;
         }
         _icon = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6799 == null;
      }
      
      public function setVisible(param1:IIconWindow, param2:Boolean) : void
      {
         _icon = param1;
         if(_icon == null)
         {
            return;
         }
         _icon.visible = param2;
         if(param2)
         {
            _icon.style = FRAMES[_SafeStr_7975];
            _SafeStr_6799.start();
         }
         else
         {
            _SafeStr_6799.stop();
         }
      }
      
      private function onTimer(param1:Event) : void
      {
         if(_icon == null)
         {
            return;
         }
         _SafeStr_7975 = _SafeStr_7975 + 1;
         if(_SafeStr_7975 >= FRAMES.length)
         {
            _SafeStr_7975 = 0;
         }
         _icon.style = FRAMES[_SafeStr_7975];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7975 = "_-uo"
 */
