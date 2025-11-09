package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdown;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class DropdownPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_6144;
      
      private var _SafeStr_2452:ExpandableDropdown;
      
      public function DropdownPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:DropdownParam)
      {
         super(param1,param2,param3);
         _container = param3.createDropdown();
         _container.caption = param4.caption;
         _SafeStr_2452 = new ExpandableDropdown(_container,param4.showMoreLocalization,param4.onChangeCallback);
         _SafeStr_2452.init(param4.options == null ? Vector.<ExpandableDropdownOption>([]) : param4.options,-1);
      }
      
      public function get selectedId() : int
      {
         return _SafeStr_2452.selectedOptionId;
      }
      
      public function get selected() : ExpandableDropdownOption
      {
         return _SafeStr_2452.selectedOption;
      }
      
      public function set selectedId(param1:int) : void
      {
         _SafeStr_2452.selectedOptionId = param1;
      }
      
      public function reinit(param1:Vector.<ExpandableDropdownOption>, param2:int) : void
      {
         _SafeStr_2452.init(param1,param2);
      }
      
      public function reset() : void
      {
         reinit(Vector.<ExpandableDropdownOption>([]),-1);
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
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
         _SafeStr_2452.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeStr_2452 = "_-D2J"
 */
