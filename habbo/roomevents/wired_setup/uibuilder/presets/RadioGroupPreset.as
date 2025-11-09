package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ItemListController;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class RadioGroupPreset extends WiredUIPreset
   {
      
      private var _container:ISelectorWindow;
      
      private var _SafeStr_7665:Vector.<RadioButtonPreset>;
      
      private var _SafeStr_8529:Function;
      
      private var _SafeStr_8436:Vector.<IItemListWindow>;
      
      private var _SafeStr_6941:int;
      
      public function RadioGroupPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:Function, param6:int = 1)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("radio_group_view") as ISelectorWindow;
         _SafeStr_6941 = param6;
         var _loc8_:int = 0;
         var _loc7_:IItemListWindow = null;
         if(_SafeStr_6941 > 0)
         {
            _SafeStr_8436 = new Vector.<IItemListWindow>();
         }
         _SafeStr_7665 = new Vector.<RadioButtonPreset>();
         for each(var _loc10_ in param4)
         {
            var _loc9_:RadioButtonPreset = param2.createRadioButton(_loc10_);
            _SafeStr_7665.push(null);
            if(param6 > 1)
            {
               if(_loc8_ % param6 == 0)
               {
                  _loc7_ = param2.createLayout("horizontal_list_view") as IItemListWindow;
                  _loc7_.spacing = param3.genericHorizontalSpacing;
                  _SafeStr_8436.push(_loc7_);
                  itemList.addListItem(_loc7_);
               }
               _loc7_.addListItem(null.window);
            }
            else
            {
               itemList.addListItem(null.window);
            }
            if(param5 != null)
            {
               null.radioButton.addEventListener("WE_SELECTED",onSelectionChange);
            }
            _loc8_++;
         }
         selected = 0;
         _SafeStr_8529 = param5;
      }
      
      private function onSelectionChange(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_8529 != null)
         {
            _SafeStr_8529(selected);
         }
      }
      
      public function get selected() : int
      {
         return _container.getSelected().id;
      }
      
      public function set selected(param1:int) : void
      {
         var _loc2_:IRadioButtonWindow = _container.findChildByName(RadioButtonPreset.OPTION_PREFIX + param1) as IRadioButtonWindow;
         _container.setSelected(_loc2_);
      }
      
      public function setOptionDisabled(param1:int, param2:Boolean) : void
      {
         _SafeStr_7665[param1].disabled = param2;
      }
      
      public function _SafeStr_2484(param1:int) : RadioButtonPreset
      {
         return _SafeStr_7665[param1];
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
         itemList.width = param1;
         var _loc2_:int = (param1 - (_SafeStr_6941 - 1) * _SafeStr_6580.genericHorizontalSpacing) / _SafeStr_6941;
         var _loc3_:int = 0;
         for each(var _loc4_ in _SafeStr_7665)
         {
            _loc4_.resizeToWidth(_loc2_);
            if(_SafeStr_6941 > 1)
            {
               var _loc5_:IItemListWindow = _SafeStr_8436[int(_loc3_ / _SafeStr_6941)];
               if(_loc4_.window.height > null.height)
               {
                  null.height = _loc4_.window.height;
               }
            }
            _loc3_++;
         }
      }
      
      private function get itemList() : ItemListController
      {
         return _container.findChildByName("radio_button_list") as ItemListController;
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override protected function get childPresets() : Array
      {
         return toArray(_SafeStr_7665);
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
         _SafeStr_7665 = null;
         _SafeStr_8529 = null;
         _SafeStr_8436 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_6941 = "_-42P"
 * @identifier _SafeStr_7665 = "_-uz"
 * @identifier _SafeStr_8436 = "_-ZX"
 * @identifier _SafeStr_8529 = "_-32G"
 */
