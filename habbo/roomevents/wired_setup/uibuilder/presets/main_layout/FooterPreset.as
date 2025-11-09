package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.ButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.ButtonRowPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SplitterPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class FooterPreset extends WiredUIPreset
   {
      
      private var _container:IItemListWindow;
      
      private var _splitter:SplitterPreset;
      
      private var _SafeStr_6556:ButtonRowPreset;
      
      private var _SafeStr_2171:ButtonPreset;
      
      public function FooterPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Function, param5:Function)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("vertical_list_view") as IItemListWindow;
         _splitter = param2.createSplitter();
         _SafeStr_2171 = param2.createButton(loc("wiredfurni.ready"),param4);
         var _loc6_:ButtonPreset = param2.createButton(loc("cancel"),param5);
         _SafeStr_6556 = param2.createButtonRow([_SafeStr_2171,_loc6_]);
         _SafeStr_6556.window.x = param3.sectionLeftRightMargin;
         _container.spacing = _SafeStr_6580.sectionSpacing;
         _container.addListItem(_splitter.window);
         _container.addListItem(_SafeStr_6556.window);
         _container.background = true;
         _container.color = 0xFF000000 | _SafeStr_6580.frameColor;
      }
      
      public function set saveButtonDisabled(param1:Boolean) : void
      {
         _SafeStr_2171.disabled = param1;
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      public function set splitterVisible(param1:Boolean) : void
      {
         _splitter.visible = param1;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
         _splitter.resizeToWidth(param1);
         _SafeStr_6556.resizeToWidth(param1 - _SafeStr_6580.sectionLeftRightMargin * 2);
      }
      
      override protected function get childPresets() : Array
      {
         return [_splitter,_SafeStr_6556];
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
         _splitter = null;
         _SafeStr_6556 = null;
         _SafeStr_2171 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_2171 = "_-u6"
 * @identifier _SafeStr_6556 = "_-O23"
 * @identifier _SafeStr_6580 = "_-811"
 */
