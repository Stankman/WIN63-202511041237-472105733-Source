package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.views
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.MenuPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements.MenuItem;
   
   public class MenuItemView implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _window:IRegionWindow;
      
      private var _preset:MenuPreset;
      
      private var _SafeStr_6854:MenuItem;
      
      private var _SafeStr_8115:Boolean = false;
      
      private var _SafeStr_9049:Boolean = false;
      
      private var _SafeStr_8412:Boolean = false;
      
      private var _ignoreEvents:Boolean = false;
      
      public function MenuItemView(param1:MenuPreset, param2:MenuItem)
      {
         super();
         _preset = param1;
         _SafeStr_6854 = param2;
         _window = param1.menuItemTemplate.clone() as IRegionWindow;
         textWindow.text = param2.name;
         checkboxWindow.visible = param2.hasCheckbox;
         if(param2.tooltip != null && param2.tooltip.length > 0)
         {
            _window.toolTipCaption = param2.tooltip;
         }
         _window.addEventListener("WME_OVER",onHover);
         _window.addEventListener("WME_OUT",onHoverEnd);
         _window.addEventListener("WME_CLICK",onClick);
         checkboxWindow.addEventListener("WME_OVER",onCheckboxHover);
         checkboxWindow.addEventListener("WME_OUT",onCheckboxHoverEnd);
         checkboxWindow.addEventListener("WE_SELECTED",onSelectedChange);
         checkboxWindow.addEventListener("WE_UNSELECTED",onSelectedChange);
         updateUI();
      }
      
      private function onSelectedChange(param1:_SafeCls_5966) : void
      {
         if(_ignoreEvents)
         {
            return;
         }
         if(_SafeStr_6854.selectedChange != null)
         {
            _SafeStr_6854.selectedChange(checkboxWindow.isSelected);
         }
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_8412)
         {
            return;
         }
         if(_SafeStr_6854.hasCheckbox)
         {
            selected = !selected;
         }
         if(_SafeStr_6854.onClick != null)
         {
            _SafeStr_6854.onClick();
         }
         if(!_SafeStr_6854.hasCheckbox)
         {
            _preset.requestClose();
         }
      }
      
      private function onHoverEnd(param1:WindowMouseEvent) : void
      {
         _SafeStr_8115 = false;
         updateUI();
      }
      
      private function onHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_8115 = true;
         updateUI();
      }
      
      private function onCheckboxHoverEnd(param1:WindowMouseEvent) : void
      {
         _SafeStr_9049 = false;
         updateUI();
      }
      
      private function onCheckboxHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_9049 = true;
         updateUI();
      }
      
      private function updateUI() : void
      {
         _window.background = (_SafeStr_8115 || _SafeStr_9049) && !_SafeStr_8412;
         Util.disableSection(_window,_SafeStr_8412);
      }
      
      public function get selected() : Boolean
      {
         if(_SafeStr_6854.hasCheckbox)
         {
            return checkboxWindow.isSelected;
         }
         return false;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _ignoreEvents = true;
         if(_SafeStr_6854.hasCheckbox)
         {
            if(param1)
            {
               checkboxWindow.select();
            }
            else
            {
               checkboxWindow.unselect();
            }
            if(_SafeStr_6854.selectedChange != null)
            {
               _SafeStr_6854.selectedChange(checkboxWindow.isSelected);
            }
            if(_SafeStr_6854.onClick != null)
            {
               _SafeStr_6854.onClick();
            }
         }
         _ignoreEvents = false;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_8412;
      }
      
      public function set disabled(param1:Boolean) : void
      {
         _SafeStr_8412 = param1;
         updateUI();
      }
      
      public function get requestedMinWidth() : int
      {
         return textWindow.x + textWindow.width;
      }
      
      public function get menuItem() : MenuItem
      {
         return _SafeStr_6854;
      }
      
      public function get window() : IRegionWindow
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _window = null;
         _preset = null;
         _SafeStr_6854 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get textWindow() : ITextWindow
      {
         return _window.findChildByName("text") as ITextWindow;
      }
      
      private function get checkboxWindow() : _SafeCls_6016
      {
         return _window.findChildByName("checkbox") as _SafeCls_6016;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeStr_6854 = "_-i8"
 * @identifier _SafeStr_8115 = "_-X16"
 * @identifier _SafeStr_8412 = "_-cI"
 * @identifier _SafeStr_9049 = "_-g1b"
 */
