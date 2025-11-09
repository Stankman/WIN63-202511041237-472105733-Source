package com.sulake.habbo.ui.widget.furniture.dimmer
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class DimmerView
   {
      
      private static const _SafeStr_10378:Number = 100;
      
      private static const _SafeStr_10331:Number = 100;
      
      private var _window:_SafeCls_5986;
      
      private var _tabContext:ITabContextWindow;
      
      private var _windowXML:XML;
      
      private var _SafeStr_6541:DimmerFurniWidget;
      
      private var _SafeStr_7068:DimmerViewColorGrid;
      
      private var _SafeStr_7158:DimmerViewAlphaSlider;
      
      private var _SafeStr_8579:int;
      
      private var _SafeStr_7304:int;
      
      private var _SafeStr_8562:int;
      
      public function DimmerView(param1:DimmerFurniWidget)
      {
         super();
         _SafeStr_6541 = param1;
      }
      
      public function get selectedBrightness() : int
      {
         return _SafeStr_8579;
      }
      
      public function get selectedColorIndex() : int
      {
         return _SafeStr_7304;
      }
      
      public function get selectedType() : int
      {
         return _SafeStr_8562;
      }
      
      public function dispose() : void
      {
         hideInterface();
         _SafeStr_6541 = null;
      }
      
      public function showInterface() : void
      {
         if(_window == null)
         {
            createWindow();
         }
         selectPreset(_SafeStr_6541.selectedPresetIndex);
         update();
      }
      
      public function update() : void
      {
         var _loc2_:String = null;
         if(_window == null || _SafeStr_6541 == null)
         {
            return;
         }
         var _loc1_:Boolean = _SafeStr_6541.isOn;
         var _loc3_:_SafeCls_5959 = _window.findChildByName("on_off_button");
         if(_loc3_ != null)
         {
            _loc2_ = _loc1_ ? "${widget.dimmer.button.off}" : "${widget.dimmer.button.on}";
            _loc3_.caption = _loc2_;
         }
         _loc3_ = _window.findChildByName("tabbedview");
         if(_loc3_ != null)
         {
            _loc3_.visible = _loc1_;
         }
         _loc3_ = _window.findChildByName("apply_button");
         if(_loc3_ != null)
         {
            _loc1_ ? _loc3_.enable() : _loc3_.disable();
         }
         _loc3_ = _window.findChildByName("off_border");
         if(_loc3_)
         {
            _loc3_.visible = !_loc1_;
         }
      }
      
      public function hideInterface() : void
      {
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.removePreview();
         }
         if(_SafeStr_7068 != null)
         {
            _SafeStr_7068.dispose();
            _SafeStr_7068 = null;
         }
         if(_SafeStr_7158 != null)
         {
            _SafeStr_7158.dispose();
            _SafeStr_7158 = null;
         }
         _tabContext = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_6541 == null || _SafeStr_6541.windowManager == null || windowXML == null)
         {
            return;
         }
         _window = _SafeStr_6541.windowManager.createWindow("dimmerui_container","",4,0,0x020000 | 1,new Rectangle(100,100,2,2),null,0) as _SafeCls_5986;
         _window.buildFromXML(windowXML);
         var _loc4_:_SafeCls_5959 = _window.findChildByTag("close");
         if(_loc4_ != null)
         {
            null.procedure = onWindowClose;
         }
         _loc4_ = _window.findChildByName("color_grid_container");
         if(_loc4_ != null)
         {
            var _loc5_:_SafeCls_5959 = (null as _SafeCls_5986).findChildByName("color_grid");
            if(_loc5_ != null)
            {
               _SafeStr_7068 = new DimmerViewColorGrid(this,null as IItemGridWindow,_SafeStr_6541.windowManager,_SafeStr_6541.assets);
            }
         }
         _loc4_ = _window.findChildByName("brightness_container");
         if(_loc4_ != null)
         {
            _SafeStr_7158 = new DimmerViewAlphaSlider(this,null as _SafeCls_5986,_SafeStr_6541.assets);
         }
         _tabContext = ITabContextWindow(_window.findChildByName("tab_context"));
         selectTab(_SafeStr_6541.selectedPresetIndex);
         var _loc6_:int = 0;
         while(0 < _tabContext.numTabItems)
         {
            var _loc1_:ITabButtonWindow = _tabContext.getTabItemAt(0);
            null.setParamFlag(1,true);
            null.procedure = onTabClick;
            _loc6_++;
         }
         _loc4_ = _window.findChildByName("type_checkbox");
         if(_loc4_ != null)
         {
            null.addEventListener("WME_CLICK",onMouseEvent);
         }
         _loc4_ = _window.findChildByName("apply_button");
         if(_loc4_ != null)
         {
            null.addEventListener("WME_CLICK",onMouseEvent);
         }
         _loc4_ = _window.findChildByName("on_off_button");
         if(_loc4_ != null)
         {
            null.addEventListener("WME_CLICK",onMouseEvent);
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("off_image") as _SafeCls_6139;
         var _loc7_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName("dimmer_info") as BitmapDataAsset;
         if(_loc2_ != null && _loc7_ != null)
         {
            _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height);
            var _loc3_:BitmapData = _loc7_.content as BitmapData;
         }
      }
      
      private function onMouseEvent(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_6016 = null;
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc4_:String;
         switch(_loc4_ = _loc2_.name)
         {
            case "type_checkbox":
               _loc3_ = param1.target as _SafeCls_6016;
               if(_loc3_ == null)
               {
                  return;
               }
               if(_loc3_.isSelected)
               {
                  selectedType = 2;
               }
               else
               {
                  selectedType = 1;
               }
               _SafeStr_6541.previewCurrentSetting();
               break;
            case "apply_button":
               _SafeStr_6541.storeCurrentSetting(true);
               break;
            case "cancel":
            case "close":
               hideInterface();
               break;
            case "on_off_button":
               _SafeStr_6541.changeRoomDimmerState();
         }
      }
      
      private function onTabClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_SELECTED")
         {
            return;
         }
         _SafeStr_6541.storeCurrentSetting(false);
         var _loc3_:int = param2.id;
         selectPreset(_loc3_);
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideInterface();
      }
      
      private function selectPreset(param1:int) : void
      {
         if(_SafeStr_6541 == null || _SafeStr_6541.presets == null || param1 < 0 || param1 >= _SafeStr_6541.presets.length)
         {
            return;
         }
         _SafeStr_6541.selectedPresetIndex = param1;
         var _loc2_:DimmerFurniWidgetPresetItem = _SafeStr_6541.presets[param1];
         if(_loc2_ == null)
         {
            return;
         }
         selectTab(param1);
         _SafeStr_8579 = _loc2_.light;
         if(_SafeStr_7158 != null)
         {
            _SafeStr_7158.setValue(_SafeStr_8579);
         }
         _SafeStr_7304 = colors.indexOf(_loc2_.color);
         if(_SafeStr_7068 != null)
         {
            _SafeStr_7068.setSelectedColorIndex(_SafeStr_7304);
         }
         selectedType = _loc2_.type;
         _SafeStr_6541.previewCurrentSetting();
      }
      
      private function selectTab(param1:int) : void
      {
         if(_tabContext == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _tabContext.getTabItemAt(param1);
         if(_loc2_ != null)
         {
            _tabContext.selector.setSelected(_loc2_ as ISelectableWindow);
         }
      }
      
      private function getSelectedTabIndex() : int
      {
         if(_tabContext == null)
         {
            return -1;
         }
         var _loc1_:ISelectableWindow = _tabContext.selector.getSelected();
         return _tabContext.selector.getSelectableIndex(_loc1_);
      }
      
      private function get windowXML() : XML
      {
         if(_windowXML != null)
         {
            return _windowXML;
         }
         if(_SafeStr_6541 == null || _SafeStr_6541.assets == null || _SafeStr_6541.assets.getAssetByName("dimmer_ui") == null)
         {
            return null;
         }
         var _loc1_:XmlAsset = XmlAsset(_SafeStr_6541.assets.getAssetByName("dimmer_ui"));
         _windowXML = XML(_loc1_.content);
         return _windowXML;
      }
      
      public function get colors() : Array
      {
         if(_SafeStr_6541 == null)
         {
            return null;
         }
         return _SafeStr_6541.colors;
      }
      
      public function set selectedType(param1:int) : void
      {
         if(param1 != 1 && param1 != 2)
         {
            return;
         }
         _SafeStr_8562 = param1;
         var _loc2_:_SafeCls_6016 = _window.findChildByName("type_checkbox") as _SafeCls_6016;
         if(_loc2_ != null)
         {
            if(param1 == 2)
            {
               _loc2_.select();
            }
            else
            {
               _loc2_.unselect();
            }
         }
         if(_SafeStr_7158 != null)
         {
            _SafeStr_7158.min = _SafeStr_6541.minLights[param1 - 1];
         }
      }
      
      public function set selectedColorIndex(param1:int) : void
      {
         _SafeStr_7304 = param1;
         if(_SafeStr_7068 != null)
         {
            _SafeStr_7068.setSelectedColorIndex(param1);
         }
         _SafeStr_6541.previewCurrentSetting();
      }
      
      public function set selectedBrightness(param1:int) : void
      {
         _SafeStr_8579 = param1;
         if(_SafeStr_7158 != null)
         {
            _SafeStr_7158.setValue(param1);
         }
         _SafeStr_6541.previewCurrentSetting();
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
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7068 = "_-S8"
 * @identifier _SafeStr_7158 = "_-q1i"
 * @identifier _SafeStr_7304 = "_-wd"
 * @identifier _SafeStr_8562 = "_-R1l"
 * @identifier _SafeStr_8579 = "_-Wi"
 * @identifier _SafeStr_10331 = "_-E3"
 * @identifier _SafeStr_10378 = "_-s1G"
 */
