package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class ButtonRowPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_2134:SimpleListViewPreset;
      
      public function ButtonRowPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("growing_container_view") as _SafeCls_5986;
         _SafeStr_2134 = param2.createSimpleListView(false,param4);
         _SafeStr_2134.spacing = param3.buttonRowSpacing;
         _container.addChild(_SafeStr_2134.window);
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_2134.resizeToWidth(param1);
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_2134];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _container.dispose();
         _container = null;
         _SafeStr_2134 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2134 = "_-q1N"
 */
