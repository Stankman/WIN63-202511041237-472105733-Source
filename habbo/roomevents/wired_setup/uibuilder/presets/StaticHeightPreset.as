package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class StaticHeightPreset extends WiredUIPreset
   {
      
      private var _window:_SafeCls_5986;
      
      private var _subPreset:WiredUIPreset;
      
      public function StaticHeightPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:WiredUIPreset, param5:int)
      {
         super(param1,param2,param3);
         _window = param2.createLayout("container_view") as _SafeCls_5986;
         _subPreset = param4;
         _window.addChild(_subPreset.window);
         _window.height = param5;
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _window.width = param1;
         _subPreset.resizeToWidth(param1);
      }
      
      override protected function get childPresets() : Array
      {
         return [_subPreset];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _window.dispose();
         _window = null;
         _subPreset = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 */
