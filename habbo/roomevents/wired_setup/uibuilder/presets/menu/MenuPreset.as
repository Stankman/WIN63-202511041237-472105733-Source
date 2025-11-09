package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.*;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements.MenuItem;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements._SafeCls_6441;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements._SafeCls_6477;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.views.MenuItemView;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.geom.Point;
   
   public class MenuPreset extends WiredUIPreset
   {
      
      public static const SPACER:_SafeCls_6441 = new _SafeCls_6477();
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_8480:IRegionWindow;
      
      private var _SafeStr_8663:_SafeCls_5959;
      
      private var _SafeStr_7452:Vector.<MenuItemView>;
      
      private var _SafeStr_8591:_SafeCls_5959;
      
      public function MenuPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:_SafeCls_5959)
      {
         super(param1,param2,param3);
         _SafeStr_8591 = param5;
         _container = param3.createQuickMenu();
         var _loc9_:IItemListWindow = menuList;
         var _loc7_:int = _container.width - _loc9_.width;
         var _loc8_:int = _container.height - _loc9_.height;
         _SafeStr_8480 = _loc9_.removeListItem(_loc9_.findChildByName("menu_item_template")) as IRegionWindow;
         _SafeStr_8663 = _loc9_.removeListItem(_loc9_.findChildByName("spacer_template"));
         _SafeStr_7452 = new Vector.<MenuItemView>();
         var _loc12_:int = 0;
         for each(var _loc13_ in param4)
         {
            var _loc6_:MenuItem = _loc13_ as MenuItem;
            var _loc11_:_SafeCls_6477 = _loc13_ as _SafeCls_6477;
         }
         _container.width = _loc12_ + _loc7_ + param3.menuRightOffset;
         _container.height = _loc9_.height + _loc8_;
         _container.addEventListener("WE_DEACTIVATED",onDeactivate);
      }
      
      private function onDeactivate(param1:_SafeCls_5966) : void
      {
         requestClose();
      }
      
      public function requestOpen() : void
      {
         var _loc1_:_SafeCls_6080 = _roomEvents.windowManager.getDesktop(1);
         if(_loc1_ != null)
         {
            _loc1_.addChild(_container);
         }
         var _loc2_:Point = new Point();
         _SafeStr_8591.getGlobalPosition(_loc2_);
         _container.x = _loc2_.x;
         _container.y = _loc2_.y + _SafeStr_8591.height;
         _container.visible = true;
         _container.activate();
      }
      
      public function requestClose() : void
      {
         var _loc1_:_SafeCls_6080 = _roomEvents.windowManager.getDesktop(1);
         if(_loc1_ != null)
         {
            _loc1_.removeChild(_container);
         }
      }
      
      public function setSelected(param1:int, param2:Boolean) : void
      {
         _SafeStr_7452[param1].selected = param2;
      }
      
      public function getSelected(param1:int) : Boolean
      {
         return _SafeStr_7452[param1].selected;
      }
      
      public function setDisabled(param1:int, param2:Boolean) : void
      {
         _SafeStr_7452[param1].disabled = param2;
      }
      
      public function getDisabled(param1:int) : Boolean
      {
         return _SafeStr_7452[param1].disabled;
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return false;
      }
      
      override public function get staticWidth() : int
      {
         return _container.width;
      }
      
      override protected function get childPresets() : Array
      {
         return [];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         for each(var _loc1_ in _SafeStr_7452)
         {
            _loc1_.dispose();
         }
         _SafeStr_7452 = null;
         _container.dispose();
         _container = null;
         _SafeStr_8480.dispose();
         _SafeStr_8480 = null;
         _SafeStr_8663.dispose();
         _SafeStr_8663 = null;
         _SafeStr_8591 = null;
      }
      
      private function get menuList() : IItemListWindow
      {
         return _container.findChildByName("menu_list") as IItemListWindow;
      }
      
      public function get menuItemTemplate() : IRegionWindow
      {
         return _SafeStr_8480;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6441 = "_-70"
 * @identifier _SafeCls_6477 = "_-PM"
 * @identifier _SafeStr_7452 = "_-F1x"
 * @identifier _SafeStr_8480 = "_-T1z"
 * @identifier _SafeStr_8591 = "_-C2B"
 * @identifier _SafeStr_8663 = "_-X1H"
 */
