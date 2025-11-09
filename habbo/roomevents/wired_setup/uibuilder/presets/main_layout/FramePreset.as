package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import _SafePkg_224._SafeCls_223;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6035;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes._SafeCls_6467;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.*;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.MenuPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements.MenuItem;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class FramePreset extends WiredUIPreset
   {
      
      private static const MENU_COPY:int = 0;
      
      private static const MENU_PASTE:int = 1;
      
      private static const MENU_COPY_INTO:int = 2;
      
      private static const MENU_CLEAR_PICKS:int = 3;
      
      private static const MENU_RESET:int = 4;
      
      private static const MENU_OPEN_CREATOR_TOOLS:int = 5;
      
      private static const MENU_SAVE:int = 6;
      
      private static const MENU_CLOSE:int = 7;
      
      protected var _frame:_SafeCls_6138;
      
      protected var _headerPreset:HeaderPreset;
      
      protected var _listPreset:SimpleListViewPreset;
      
      private var _SafeStr_8669:Function;
      
      private var _holderKey:String;
      
      private var _SafeStr_3163:int;
      
      private var _leftRightMargin:int;
      
      private var _topBottomMargin:int;
      
      private var _ignoreEvents:Boolean;
      
      private var _SafeStr_6898:MenuPreset;
      
      public function FramePreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:Function, param6:String, param7:int, param8:Boolean = false)
      {
         super(param1,param2,param3);
         _SafeStr_8669 = param5;
         _holderKey = param6;
         _SafeStr_3163 = param7;
         _frame = param3.createFrame();
         _leftRightMargin = _frame.width - _frame.margins.right + _frame.margins.left;
         _topBottomMargin = _frame.height - _frame.margins.bottom + _frame.margins.top;
         createListView(param4);
         _listPreset.window.addEventListener("WE_RESIZED",onContentsResized);
         _frame.findChildByTag("close").addEventListener("WME_CLICK",onCloseClicked);
         _frame.content.addChild(_listPreset.window);
         _frame.color = _SafeStr_6580.frameColor;
         if(param8)
         {
            _frame.setParamFlag(65536,true);
            _frame.addEventListener("WE_RESIZED",onFrameResized);
         }
         if(_frame.menuButton != null)
         {
            _frame.menuButtonVisible = true;
            _frame.menuButton.addEventListener("WME_CLICK",onMenuButtonClick);
         }
         createMenuPreset();
      }
      
      protected function createListView(param1:Array) : void
      {
         var _loc4_:SpacerPreset = null;
         var _loc5_:int = 0;
         var _loc6_:WiredUIPreset = null;
         var _loc3_:int = _SafeStr_6580.sectionSpacing;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc6_ = param1[_loc5_];
            if(_loc6_ is HeaderPreset)
            {
               _headerPreset = _loc6_ as HeaderPreset;
            }
            _loc2_.push(_loc6_);
            if(_loc5_ < param1.length - 1)
            {
               _loc4_ = _SafeStr_6665.createSpacer(_loc3_);
               _loc6_.blendSpacer = _loc4_;
               _loc2_.push(_loc4_);
            }
            _loc5_++;
         }
         _listPreset = _SafeStr_6665.createSimpleListView(true,_loc2_);
         _listPreset.spacing = 0;
         _listPreset.backgroundColor = _SafeStr_6580.backgroundColor;
      }
      
      private function onMenuButtonClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_6898.requestOpen();
      }
      
      public function refreshForNewTriggerable() : void
      {
         _SafeStr_6898.setSelected(2,false);
         updateButtonDisabledStates();
      }
      
      public function updateButtonDisabledStates() : void
      {
         var _loc1_:_SafeCls_6035 = _roomEvents.wiredCtrl;
         var _loc2_:Boolean = _roomEvents.wiredMenu.hasWritePermission;
         _SafeStr_6898.setDisabled(0,!_loc2_);
         _SafeStr_6898.setDisabled(1,!_loc2_ || !_loc1_.hasCurrentElementInClipboard());
         _SafeStr_6898.setDisabled(2,!_loc2_);
         _SafeStr_6898.setDisabled(3,!_loc2_ || _loc1_.getStuffIds().length + _loc1_.getStuffIds2().length == 0);
         _SafeStr_6898.setDisabled(4,!_loc2_);
         _SafeStr_6898.setDisabled(5,false);
         _SafeStr_6898.setDisabled(6,!_loc2_);
         _SafeStr_6898.setDisabled(7,false);
      }
      
      private function createMenuPreset() : void
      {
         var _loc1_:Array = [new MenuItem("${wiredfurni.params.menu.copy}",onCopyConfigMenuClick,"${wiredfurni.params.menu.copy_paste.tooltip}"),new MenuItem("${wiredfurni.params.menu.paste}",onPasteConfigMenuClick,"${wiredfurni.params.menu.copy_paste.tooltip}"),new MenuItem("${wiredfurni.params.menu.paste_into}",null,"${wiredfurni.params.menu.paste_into.tooltip}",true),MenuPreset.SPACER,new MenuItem("${wiredfurni.params.menu.clear_picks}",onClearPicksMenuClick),new MenuItem("${wiredfurni.params.menu.reset}",onResetMenuClick),MenuPreset.SPACER,new MenuItem("${wiredfurni.params.menu.open_menu}",onOpenMenuMenuClick),MenuPreset.SPACER,new MenuItem("${wiredfurni.params.menu.save}",onSaveMenuClick,"${wiredfurni.params.menu.save.tooltip}"),new MenuItem("${wiredfurni.params.menu.close}",onCloseMenuClick)];
         if(_holderKey == "action" && _SafeStr_3163 == _SafeCls_6467.RESET)
         {
            _loc1_.push(MenuPreset.SPACER);
            _loc1_.push(new MenuItem("Erase from existence",onEraseClick));
         }
         _SafeStr_6898 = _SafeStr_6665.createMenuPreset(_loc1_,_frame.menuButton);
      }
      
      private function onFrameResized(param1:_SafeCls_5966) : void
      {
         if(!_ignoreEvents)
         {
            resizeToWidth(_frame.width);
         }
      }
      
      private function onContentsResized(param1:_SafeCls_5966) : void
      {
         if(!_ignoreEvents)
         {
            fixHeight();
         }
      }
      
      private function onCloseClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_8669 != null)
         {
            _SafeStr_8669();
         }
      }
      
      public function get isCopyingIntoMode() : Boolean
      {
         return _SafeStr_6898.getSelected(2);
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _frame;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _ignoreEvents = true;
         _frame.width = param1;
         _listPreset.resizeToWidth(param1 - _leftRightMargin);
         _ignoreEvents = false;
         fixHeight();
      }
      
      private function get headerFrameBackground() : _SafeCls_5959
      {
         return _frame.findChildByTag("wired_header_bg");
      }
      
      private function fixHeight() : void
      {
         _ignoreEvents = true;
         var _loc2_:int = _listPreset.window.height + _topBottomMargin;
         _frame.limits.minHeight = _loc2_;
         _frame.limits.maxHeight = _loc2_;
         _frame.height = _loc2_;
         _ignoreEvents = false;
         var _loc1_:_SafeCls_5959 = headerFrameBackground;
         if(_loc1_ != null && _headerPreset != null)
         {
            _loc1_.height = _headerPreset.window.height + _frame.margins.top + _SafeStr_6580.sectionSpacing;
         }
      }
      
      override protected function get childPresets() : Array
      {
         return [_listPreset,_SafeStr_6898];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _frame.dispose();
         _frame = null;
         _listPreset = null;
         _SafeStr_8669 = null;
         _SafeStr_6898 = null;
      }
      
      public function onCopyConfigMenuClick() : void
      {
         _roomEvents.wiredCtrl.createClipboardCopy();
      }
      
      public function onPasteConfigMenuClick() : void
      {
         _roomEvents.wiredCtrl.pasteFromClipboard();
      }
      
      public function onClearPicksMenuClick() : void
      {
         _roomEvents.wiredCtrl.clearStuffPicks();
      }
      
      public function onResetMenuClick() : void
      {
         _roomEvents.wiredCtrl.resetToDefault();
      }
      
      public function onOpenMenuMenuClick() : void
      {
         _roomEvents.context.createLinkEvent("wiredmenu/open");
      }
      
      public function onSaveMenuClick() : void
      {
         _roomEvents.wiredCtrl.update(1);
      }
      
      public function onCloseMenuClick() : void
      {
         _roomEvents.wiredCtrl.close();
      }
      
      public function onEraseClick() : void
      {
         _roomEvents.send(new _SafeCls_223("wf15",_holderKey + _SafeStr_3163));
         _roomEvents.wiredCtrl.close();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_223 = "_-FB"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6035 = "_-I22"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6467 = "_-GY"
 * @identifier _SafePkg_224 = "_-G2E"
 * @identifier _SafeStr_3163 = "_-qn"
 * @identifier _SafeStr_6580 = "_-811"
 * @identifier _SafeStr_6665 = "_-ii"
 * @identifier _SafeStr_6898 = "_-N1v"
 * @identifier _SafeStr_8669 = "_-Xh"
 */
