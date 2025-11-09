package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6174;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextualButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class HeaderPreset extends WiredUIPreset
   {
      
      public static const _SafeStr_10412:int = 0;
      
      public static const _SafeStr_10397:int = 1;
      
      public static const BUTTON_MODE_VARIABLE_MENU:int = 2;
      
      private var _SafeStr_9995:int;
      
      private var _container:_SafeCls_5986;
      
      private var _listPreset:SimpleListViewPreset;
      
      protected var _width:int;
      
      public function HeaderPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:_SafeCls_6174, param6:int, param7:Function, param8:Function)
      {
         super(param1,param2,param3);
         _SafeStr_9995 = param6;
         _container = param2.createLayout("container_view") as _SafeCls_5986;
         var _loc9_:Array = [];
         var _loc11_:WiredUIPreset = createTopHeaderElement(param4,param5);
         _loc9_.push(_loc11_);
         var _loc10_:TextualButtonPreset = null;
         if(param6 == 1)
         {
            _loc10_ = param2.createTextualButtonPreset(loc("wiredfurni.applysnapshot"),param7);
         }
         else if(param6 == 2)
         {
            _loc10_ = param2.createTextualButtonPreset(loc("wiredfurni.view_in_menu"),param8);
         }
         if(_loc10_ != null)
         {
            _loc9_.push(_loc10_.alignCenter());
         }
         _listPreset = param2.createSimpleListView(true,_loc9_);
         _container.addChild(_listPreset.window);
         _listPreset.window.x = _SafeStr_6580.headerMargin;
         _listPreset.window.y = _SafeStr_6580.headerMargin;
      }
      
      protected function createTopHeaderElement(param1:String, param2:_SafeCls_6174) : WiredUIPreset
      {
         return null;
      }
      
      public function updateName(param1:String) : void
      {
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _width = param1;
         var _loc2_:int = _SafeStr_6580.headerMargin + (_SafeStr_9995 == 0 ? _SafeStr_6580.headerMargin : _SafeStr_6580.headerBottomMarginWithLink);
         _listPreset.resizeToWidth(param1 - _SafeStr_6580.headerMargin * 2);
         _container.width = param1;
         _container.height = _listPreset.window.height + _loc2_;
      }
      
      override protected function get childPresets() : Array
      {
         return [_listPreset];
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
         _listPreset = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_9995 = "_-r1w"
 * @identifier _SafeStr_10397 = "_-i1F"
 * @identifier _SafeStr_10412 = "_-01V"
 */
