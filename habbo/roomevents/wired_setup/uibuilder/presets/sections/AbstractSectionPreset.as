package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class AbstractSectionPreset extends WiredUIPreset
   {
      
      protected var _SafeStr_7168:SectionPreset;
      
      public function AbstractSectionPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super(param1,param2,param3);
      }
      
      protected function initializeSection(param1:String, param2:WiredUIPreset, param3:SectionParam = null) : void
      {
         _SafeStr_7168 = _SafeStr_6665.createSection(param1,param2,param3);
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _SafeStr_7168.window;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_7168.resizeToWidth(param1);
      }
      
      public function set splitterVisible(param1:Boolean) : void
      {
         _SafeStr_7168.splitterVisible = param1;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_7168];
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7168 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_6665 = "_-ii"
 * @identifier _SafeStr_7168 = "_-MB"
 */
