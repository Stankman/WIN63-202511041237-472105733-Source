package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class PaddedContainerPreset extends WiredUIPreset
   {
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7330:WiredUIPreset;
      
      private var _SafeStr_7728:int;
      
      private var _top:int;
      
      private var _SafeStr_7628:int;
      
      private var _SafeStr_7588:int;
      
      private var _ignoreListeners:Boolean = false;
      
      public function PaddedContainerPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:WiredUIPreset, param5:int, param6:int, param7:int, param8:int, param9:_SafeCls_5986 = null)
      {
         super(param1,param2,param3);
         _SafeStr_7728 = param5;
         _top = param6;
         _SafeStr_7628 = param7;
         _SafeStr_7588 = param8;
         _window = param9;
         if(_window == null)
         {
            _window = param2.createLayout("growing_container_view") as _SafeCls_5986;
         }
         _window.addChild(param4.window);
         _SafeStr_7330 = param4;
         _SafeStr_7330.window.x = _SafeStr_7728;
         _SafeStr_7330.window.y = _top;
         _SafeStr_7330.window.addEventListener("WE_RESIZED",onResizeListener);
      }
      
      private function onResizeListener(param1:_SafeCls_5966) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         resizeToWidth(_window.width);
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_7330];
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         _ignoreListeners = true;
         super.resizeToWidth(param1);
         _window.width = param1;
         _SafeStr_7330.resizeToWidth(param1 - _SafeStr_7728 - _SafeStr_7628);
         _window.height = _SafeStr_7330.window.height + _top + _SafeStr_7588;
         _ignoreListeners = false;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_7330.window.removeEventListener("WE_RESIZED",onResizeListener);
         super.dispose();
         _window.dispose();
         _window = null;
         _SafeStr_7330 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_7330 = "_-A2K"
 * @identifier _SafeStr_7588 = "_-pW"
 * @identifier _SafeStr_7628 = "_-M1K"
 * @identifier _SafeStr_7728 = "_-rf"
 */
