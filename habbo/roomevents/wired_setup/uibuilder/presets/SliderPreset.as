package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowControllerNew;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class SliderPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_5986;
      
      private var _listPreset:SimpleListViewPreset;
      
      private var _SafeStr_7515:SliderWindowControllerNew;
      
      public function SliderPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Number = 0, param5:Number = 1, param6:Number = 0)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("container_view") as _SafeCls_5986;
         var _loc7_:_SafeCls_5986 = param3.createSlider();
         _SafeStr_7515 = new SliderWindowControllerNew(_loc7_,param4,param5,param6);
         _listPreset = param2.createSimpleListView(false,[param2.createIconButtonPreset("left",_SafeStr_7515.moveSliderToLeft),wrapWindow(_loc7_),param2.createIconButtonPreset("right",_SafeStr_7515.moveSliderToRight)],true);
         _listPreset.spacing = param3.LRContainerSpacing;
         _container.addChild(_listPreset.window);
         _listPreset.window.x = param3.LRContainerMargin;
         _listPreset.window.y = param3.LRContainerTopBottomPadding;
      }
      
      public function set value(param1:int) : void
      {
         _SafeStr_7515.setValue(param1);
      }
      
      public function get value() : int
      {
         return _SafeStr_7515.getValue();
      }
      
      public function addEventListener(param1:String, param2:Function) : void
      {
         _SafeStr_7515.addEventListener(param1,param2);
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
         _listPreset.resizeToWidth(param1 - _SafeStr_6580.LRContainerMargin * 2);
         _container.height = _listPreset.window.height + 2 * _SafeStr_6580.LRContainerTopBottomPadding;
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
         _SafeStr_7515.dispose();
         _SafeStr_7515 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_7515 = "_-C5"
 */
