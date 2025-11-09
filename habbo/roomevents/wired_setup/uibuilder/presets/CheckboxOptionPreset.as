package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class CheckboxOptionPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_7408:IItemListWindow;
      
      private var _SafeStr_7353:IItemListWindow;
      
      private var _checkbox:_SafeCls_6016;
      
      private var _textPreset:TextPreset;
      
      private var _extra1:WiredUIPreset;
      
      private var _extra2:WiredUIPreset;
      
      public function CheckboxOptionPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:CheckboxOptionParam)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("growing_container_view") as _SafeCls_5986;
         _SafeStr_7408 = param2.createLayout("vertical_list_view") as IItemListWindow;
         _SafeStr_7353 = param2.createLayout("horizontal_list_view") as IItemListWindow;
         _checkbox = param3.createCheckboxView();
         _checkbox.id = param4.id;
         _textPreset = param2.createText(param4.text,new TextParam(param4.extra1 != null ? 0 : 1));
         _textPreset.window.y = param3.checkboxYOffset;
         _SafeStr_7353.addListItem(_checkbox);
         _SafeStr_7353.addListItem(_textPreset.window);
         _SafeStr_7353.spacing = param3.checkboxSpacing;
         if(param4.extra1 != null)
         {
            _extra1 = param4.extra1;
            _SafeStr_7353.addListItem(_extra1.window);
         }
         _SafeStr_7408.addListItem(_SafeStr_7353);
         _SafeStr_7408.spacing = param3.optionExtraUnderSpacing;
         if(param4.extra2 != null)
         {
            _extra2 = param4.extra2;
            _SafeStr_7408.addListItem(_extra2.window);
            _extra2.window.x = param3.optionExtraUnderLeftMargin;
         }
         if(_extra1 != null || _extra2 != null)
         {
            _checkbox.addEventListener("WE_SELECTED",onSelect);
            _checkbox.addEventListener("WE_UNSELECTED",onUnSelect);
            onUnSelect(null);
         }
         _container.addChild(_SafeStr_7408);
      }
      
      private function onSelect(param1:_SafeCls_5966) : void
      {
         if(_extra1 != null)
         {
            _extra1.disabled = false;
         }
         if(_extra2 != null)
         {
            _extra2.disabled = false;
         }
      }
      
      private function onUnSelect(param1:_SafeCls_5966) : void
      {
         if(_extra1 != null)
         {
            _extra1.disabled = true;
         }
         if(_extra2 != null)
         {
            _extra2.disabled = true;
         }
      }
      
      override public function set disabled(param1:Boolean) : void
      {
         super.disabled = param1;
         if(!param1 && !selected)
         {
            onUnSelect(null);
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         Util.select(_checkbox,param1);
      }
      
      public function get selected() : Boolean
      {
         return _checkbox.isSelected;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
         _SafeStr_7408.width = param1;
         _SafeStr_7353.width = param1;
         if(!_textPreset.canStretch && _extra1 != null)
         {
            throw new Error("Illegal UI combination: could not determine width of text");
         }
         if(_extra1 == null)
         {
            _textPreset.resizeToWidth(param1 - _textPreset.window.x);
         }
         else
         {
            _textPreset.resizeToWidth(_textPreset.width);
            _extra1.resizeToWidth(param1 - _extra1.window.x);
         }
         if(_extra2 != null)
         {
            _extra2.resizeToWidth(param1 - _extra2.window.x);
         }
         _SafeStr_7353.height = Math.max(_textPreset.window.height,_extra1 == null ? 0 : _extra1.window.height,_checkbox.height);
         _container.height = Math.max(_SafeStr_7408.height + _SafeStr_6580.minimumOptionSpacing,_SafeStr_6580.minimumOptionHeight);
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      public function get checkbox() : _SafeCls_6016
      {
         return _checkbox;
      }
      
      override protected function get childPresets() : Array
      {
         var _loc1_:Array = [_textPreset];
         if(_extra1 != null)
         {
            _loc1_.push(_extra1);
         }
         if(_extra2 != null)
         {
            _loc1_.push(_extra2);
         }
         return _loc1_;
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
         _SafeStr_7408 = null;
         _SafeStr_7353 = null;
         _textPreset = null;
         _checkbox = null;
         _extra1 = null;
         _extra2 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_7353 = "_-b1z"
 * @identifier _SafeStr_7408 = "_-S1K"
 */
