package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class CheckboxGroupPreset extends WiredUIPreset
   {
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_7317:_SafeCls_58;
      
      private var _SafeStr_8529:Function;
      
      private var _SafeStr_8436:Vector.<IItemListWindow>;
      
      private var _SafeStr_6941:int;
      
      public function CheckboxGroupPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:Function, param6:int = 1)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("vertical_list_view") as IItemListWindow;
         _SafeStr_6941 = param6;
         _SafeStr_8529 = param5;
         var _loc9_:int = 0;
         var _loc7_:IItemListWindow = null;
         if(_SafeStr_6941 > 0)
         {
            _SafeStr_8436 = new Vector.<IItemListWindow>();
         }
         _SafeStr_7317 = new _SafeCls_58();
         for each(var _loc10_ in param4)
         {
            if(_loc10_.id == -1)
            {
               _loc10_.id = _loc9_;
            }
            var _loc8_:CheckboxOptionPreset = param2.createCheckboxOption(_loc10_);
            _SafeStr_7317.add(_loc10_.id,null);
            if(param6 > 1)
            {
               if(_loc9_ % param6 == 0)
               {
                  _loc7_ = param2.createLayout("horizontal_list_view") as IItemListWindow;
                  _loc7_.spacing = param3.genericHorizontalSpacing;
                  _SafeStr_8436.push(_loc7_);
                  _container.addListItem(_loc7_);
               }
               _loc7_.addListItem(null.window);
            }
            else
            {
               _container.addListItem(null.window);
            }
            if(param5 != null)
            {
               null.checkbox.addEventListener("WE_SELECTED",onSelectionChange);
               null.checkbox.addEventListener("WE_UNSELECTED",onSelectionChange);
            }
            _loc9_++;
         }
      }
      
      private function onSelectionChange(param1:_SafeCls_5966) : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_8529 != null)
         {
            _loc2_ = param1.window.id;
            _SafeStr_8529(_loc2_,_SafeStr_2484(_loc2_).selected);
         }
      }
      
      public function _SafeStr_2484(param1:int) : CheckboxOptionPreset
      {
         return _SafeStr_7317.getValue(param1);
      }
      
      public function get numCheckboxes() : int
      {
         return _SafeStr_7317.length;
      }
      
      public function get mask() : int
      {
         for each(var _loc2_ in _SafeStr_7317.getValues())
         {
            if(_loc2_.selected)
            {
               var _loc1_:* = 0 | 1 << _loc2_.checkbox.id;
            }
         }
         return 0;
      }
      
      public function set mask(param1:int) : void
      {
         var _loc2_:* = false;
         for each(var _loc3_ in _SafeStr_7317.getValues())
         {
            _loc2_ = (param1 & 1 << _loc3_.checkbox.id) != 0;
            Util.select(_loc3_.checkbox,_loc2_);
         }
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
         var _loc2_:int = (param1 - (_SafeStr_6941 - 1) * _SafeStr_6580.genericHorizontalSpacing) / _SafeStr_6941;
         var _loc3_:int = 0;
         for each(var _loc4_ in _SafeStr_7317.getValues())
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
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override protected function get childPresets() : Array
      {
         return _SafeStr_7317.getValues();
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
         _SafeStr_7317 = null;
         _SafeStr_8529 = null;
         _SafeStr_8436 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_6941 = "_-42P"
 * @identifier _SafeStr_7317 = "_-41S"
 * @identifier _SafeStr_8436 = "_-ZX"
 * @identifier _SafeStr_8529 = "_-32G"
 */
