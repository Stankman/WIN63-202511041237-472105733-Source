package com.sulake.habbo.ui.widget.furniture.areahide
{
   import _SafePkg_184._SafeCls_761;
   import _SafePkg_211._SafeCls_733;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomAreaSelectionManager;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.FurnitureAreaHideWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class AreaHideFurniWidget extends RoomWidgetBase
   {
      
      private static var AUTO_SAVE:Boolean = true;
      
      private static var _SafeStr_9671:Array = ["hidearea_info","areaselection_title","areaselection_info","options_title","invisibility_txt","invisibility_info","wallitems_txt","invert_txt","invert_info"];
      
      private var _SafeStr_7260:IRoomAreaSelectionManager;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_8049:int;
      
      private var _SafeStr_3728:Boolean;
      
      private var _SafeStr_2979:int;
      
      private var _SafeStr_3151:int;
      
      private var _width:int;
      
      private var _length:int;
      
      private var _SafeStr_7945:Boolean = false;
      
      private var _SafeStr_8287:Boolean = false;
      
      private var _SafeStr_7172:Boolean = false;
      
      public function AreaHideFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:IRoomEngine)
      {
         super(param1,param2,param3,param4);
         this.handler.widget = this;
         _SafeStr_7260 = param5.areaSelectionManager;
      }
      
      private static function disableElement(param1:Boolean, param2:_SafeCls_5959) : void
      {
         if(param1)
         {
            param2.disable();
         }
         else
         {
            param2.enable();
         }
      }
      
      public function get handler() : FurnitureAreaHideWidgetHandler
      {
         return _SafeStr_6562 as FurnitureAreaHideWidgetHandler;
      }
      
      override public function dispose() : void
      {
         destroyWindow();
         super.dispose();
      }
      
      public function open(param1:int, param2:Boolean, param3:int, param4:int, param5:int, param6:int, param7:Boolean, param8:Boolean, param9:Boolean) : void
      {
         _SafeStr_8049 = param1;
         _SafeStr_3728 = param2;
         _SafeStr_2979 = param3;
         _SafeStr_3151 = param4;
         _width = param5;
         _length = param6;
         createWindow();
         invisibilityCheckbox.isSelected = param7;
         wallItemsEnabledCheckbox.isSelected = param8;
         invertEnabledCheckbox.isSelected = param9;
         _SafeStr_7945 = false;
         _SafeStr_8287 = false;
         updateAreaSelecting();
         refreshUI();
      }
      
      private function get isActive() : Boolean
      {
         return _window != null && Boolean(_window.visible);
      }
      
      public function updateStatus(param1:int, param2:Boolean) : void
      {
         if(isActive && param1 == _SafeStr_8049 && param2 != _SafeStr_3728)
         {
            _SafeStr_3728 = param2;
            updateAreaSelecting();
            refreshUI();
         }
      }
      
      private function updateAreaSelecting() : void
      {
         if(!_SafeStr_3728)
         {
            if(!_SafeStr_7172)
            {
               _SafeStr_7172 = _SafeStr_7260.activate(onAreaSelected,"highlight_darken");
            }
            if(_SafeStr_7172)
            {
               _SafeStr_7260.setHighlight(_SafeStr_2979,_SafeStr_3151,_width,_length);
            }
         }
         else if(_SafeStr_7172)
         {
            _SafeStr_7260.deactivate();
            _SafeStr_7172 = false;
         }
      }
      
      private function createWindow() : void
      {
         if(!_window)
         {
            _window = _SafeCls_6138(windowManager.buildFromXML(assets.getAssetByName("area_hide_ui_xml").content as XML));
            _window.procedure = windowProcedure;
            invisibilityCheckbox.addEventListener("WE_SELECTED",onSettingsChanged);
            invisibilityCheckbox.addEventListener("WE_UNSELECTED",onSettingsChanged);
            wallItemsEnabledCheckbox.addEventListener("WE_SELECTED",onSettingsChanged);
            wallItemsEnabledCheckbox.addEventListener("WE_UNSELECTED",onSettingsChanged);
            invertEnabledCheckbox.addEventListener("WE_SELECTED",onSettingsChanged);
            invertEnabledCheckbox.addEventListener("WE_UNSELECTED",onSettingsChanged);
            applyButton.visible = !AUTO_SAVE;
            _window.center();
         }
         else
         {
            _window.visible = true;
         }
      }
      
      private function hideWindow() : void
      {
         if(_window)
         {
            _window.visible = false;
            if(_SafeStr_7172)
            {
               _SafeStr_7260.deactivate();
               _SafeStr_7172 = false;
            }
            _SafeStr_8049 = -1;
            _SafeStr_3728 = false;
            _SafeStr_2979 = 0;
            _SafeStr_3151 = 0;
            _width = 0;
            _length = 0;
         }
      }
      
      private function destroyWindow() : void
      {
         hideWindow();
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function refreshUI() : void
      {
         if(_SafeStr_3728)
         {
            onOffButton.caption = localizations.getLocalization("widget.areahide.button.off");
            disableContents(true);
         }
         else
         {
            onOffButton.caption = localizations.getLocalization("widget.areahide.button.on");
            disableContents(false);
            disableElement(!_SafeStr_7945,applyButton);
            disableElement(_SafeStr_8287 || !_SafeStr_7172,selectButton);
            disableElement(!_SafeStr_7172,clearButton);
         }
      }
      
      private function disableContents(param1:Boolean) : void
      {
         var _loc3_:ITextWindow = null;
         disableElement(param1,selectButton);
         disableElement(param1,clearButton);
         disableElement(param1,applyButton);
         disableElement(param1,invisibilityCheckbox);
         invisibilityCheckbox.blend = param1 ? 0.5 : 1;
         disableElement(param1,wallItemsEnabledCheckbox);
         wallItemsEnabledCheckbox.blend = param1 ? 0.5 : 1;
         disableElement(param1,invertEnabledCheckbox);
         invertEnabledCheckbox.blend = param1 ? 0.5 : 1;
         for each(var _loc2_ in _SafeStr_9671)
         {
            _loc3_ = _window.findChildByName(_loc2_) as ITextWindow;
            _loc3_.blend = param1 ? 0.5 : 1;
         }
      }
      
      private function onAreaSelected(param1:int, param2:int, param3:int, param4:int) : void
      {
         _SafeStr_2979 = param1;
         _SafeStr_3151 = param2;
         _width = param3;
         _length = param4;
         _SafeStr_8287 = false;
         onSettingsChanged(null);
      }
      
      private function onClickSelect() : void
      {
         _SafeStr_8287 = true;
         _SafeStr_7260.startSelecting();
         refreshUI();
      }
      
      private function onClickClear() : void
      {
         _SafeStr_7260.clearHighlight();
      }
      
      private function onClickOnOff() : void
      {
         handler.container.connection.send(new _SafeCls_761(_SafeStr_8049));
      }
      
      private function onClickApply() : void
      {
         if(!_SafeStr_7945 || AUTO_SAVE)
         {
            return;
         }
         updateData();
         applyButton.disable();
      }
      
      private function updateData() : void
      {
         handler.container.connection.send(new _SafeCls_733(_SafeStr_8049,_SafeStr_2979,_SafeStr_3151,_width,_length,invisibilityCheckbox.isSelected,wallItemsEnabledCheckbox.isSelected,invertEnabledCheckbox.isSelected));
         _SafeStr_7945 = false;
      }
      
      private function onSettingsChanged(param1:_SafeCls_5966) : void
      {
         _SafeStr_7945 = true;
         if(AUTO_SAVE)
         {
            updateData();
         }
         refreshUI();
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2 != null && param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "apply_button":
                  onClickApply();
                  break;
               case "on_off_button":
                  onClickOnOff();
                  break;
               case "select_button":
                  onClickSelect();
                  break;
               case "clear_button":
                  onClickClear();
                  break;
               case "header_button_close":
                  hideWindow();
            }
         }
      }
      
      private function get selectButton() : _SafeCls_5973
      {
         _window.deactivate();
         return _window.findChildByName("select_button") as _SafeCls_5973;
      }
      
      private function get clearButton() : _SafeCls_5973
      {
         return _window.findChildByName("clear_button") as _SafeCls_5973;
      }
      
      private function get applyButton() : _SafeCls_5973
      {
         return _window.findChildByName("apply_button") as _SafeCls_5973;
      }
      
      private function get onOffButton() : _SafeCls_5973
      {
         return _window.findChildByName("on_off_button") as _SafeCls_5973;
      }
      
      private function get invisibilityCheckbox() : _SafeCls_6016
      {
         return _window.findChildByName("invisiblity_checkbox") as _SafeCls_6016;
      }
      
      private function get wallItemsEnabledCheckbox() : _SafeCls_6016
      {
         return _window.findChildByName("wallitems_checkbox") as _SafeCls_6016;
      }
      
      private function get invertEnabledCheckbox() : _SafeCls_6016
      {
         return _window.findChildByName("invert_checkbox") as _SafeCls_6016;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_733 = "_-W18"
 * @identifier _SafeCls_761 = "_-ky"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafeStr_2979 = "_-tF"
 * @identifier _SafeStr_3151 = "_-t9"
 * @identifier _SafeStr_3728 = "_-v1s"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_7172 = "_-M1V"
 * @identifier _SafeStr_7260 = "_-T1s"
 * @identifier _SafeStr_7945 = "_-62q"
 * @identifier _SafeStr_8049 = "_-m1Y"
 * @identifier _SafeStr_8287 = "_-IE"
 * @identifier _SafeStr_9671 = "_-Um"
 */
