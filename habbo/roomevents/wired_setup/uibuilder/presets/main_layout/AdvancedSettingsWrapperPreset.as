package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextualButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class AdvancedSettingsWrapperPreset extends WiredUIPreset
   {
      
      private var _container:IItemListWindow;
      
      private var _button:TextualButtonPreset = null;
      
      private var _SafeStr_7608:WiredUIPreset = null;
      
      private var _subsectionsPreset:SimpleListViewPreset;
      
      private var _isExpanded:Boolean = false;
      
      private var _alwaysExpanded:Boolean = false;
      
      public function AdvancedSettingsWrapperPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:Boolean)
      {
         super(param1,param2,param3);
         _alwaysExpanded = param5;
         _container = param2.createLayout("vertical_list_view") as IItemListWindow;
         _container.spacing = param3.sectionSpacing;
         _subsectionsPreset = _SafeStr_6665.createSimpleListView(true,param4);
         _subsectionsPreset.spacing = param3.sectionSpacing;
         _subsectionsPreset.backgroundColor = param3.advancedBackgroundColor;
         blendingBackgroundColor = param3.backgroundColor;
         if(!param5)
         {
            _button = _SafeStr_6665.createTextualButtonPreset("${wiredfurni.params.sources.expand}",expandOrCollapse);
            _SafeStr_7608 = _button.alignCenter();
            _container.addListItem(_button.window);
         }
         else
         {
            expanded = true;
         }
      }
      
      public function set expanded(param1:Boolean) : void
      {
         if(_isExpanded != param1 && !(_alwaysExpanded && _isExpanded))
         {
            expandOrCollapse();
         }
      }
      
      private function expandOrCollapse() : void
      {
         if(_isExpanded)
         {
            _container.removeListItem(_subsectionsPreset.window);
            _isExpanded = false;
            blendingBackgroundColor = _SafeStr_6580.backgroundColor;
         }
         else
         {
            _container.addListItem(_subsectionsPreset.window);
            _isExpanded = true;
            blendingBackgroundColor = _SafeStr_6580.advancedBackgroundColor;
         }
         if(_button != null)
         {
            _button.text = _isExpanded ? "${wiredfurni.params.sources.collapse}" : "${wiredfurni.params.sources.expand}";
            _SafeStr_7608.resizeToWidth(_container.width);
         }
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
         if(_SafeStr_7608 != null)
         {
            _SafeStr_7608.resizeToWidth(param1);
         }
         _subsectionsPreset.resizeToWidth(param1);
      }
      
      override protected function get childPresets() : Array
      {
         if(_SafeStr_7608 == null)
         {
            return [_subsectionsPreset];
         }
         return [_SafeStr_7608,_subsectionsPreset];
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
         _button = null;
         _SafeStr_7608 = null;
         _subsectionsPreset = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_6665 = "_-ii"
 * @identifier _SafeStr_7608 = "_-F2k"
 */
