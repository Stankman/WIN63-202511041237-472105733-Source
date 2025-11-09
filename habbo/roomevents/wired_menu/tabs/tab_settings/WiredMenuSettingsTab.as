package com.sulake.habbo.roomevents.wired_menu.tabs.tab_settings
{
   import _SafePkg_218._SafeCls_454;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_581;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_561;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_922;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_1538;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuDefaultTab;
   
   public class WiredMenuSettingsTab extends WiredMenuDefaultTab
   {
      
      private var MODIFY_PERMISSION_OPTIONS:Array = [1,2,3];
      
      private var READ_PERMISSION_OPTIONS:Array = [0,1,2,3];
      
      private var _SafeStr_2557:int = -1;
      
      private var _SafeStr_2666:int = -1;
      
      private var _SafeStr_2705:String = null;
      
      private var _ignoringCheckboxEvents:Boolean = false;
      
      private var _ignoringTimezoneEvents:Boolean = false;
      
      public function WiredMenuSettingsTab(param1:WiredMenuController, param2:_SafeCls_5986)
      {
         super(param1,param2);
         addMessageEvent(new _SafeCls_454(onWiredSettings));
         updateLoadingState();
         requestData();
         for each(var _loc4_ in MODIFY_PERMISSION_OPTIONS)
         {
            var _loc3_:_SafeCls_6016 = getModifyCheckbox(0);
            null.addEventListener("WE_SELECTED",onPermissionsChanged);
            null.addEventListener("WE_UNSELECTED",onPermissionsChanged);
         }
         for each(_loc4_ in READ_PERMISSION_OPTIONS)
         {
            _loc3_ = getReadCheckbox(0);
            null.addEventListener("WE_SELECTED",onPermissionsChanged);
            null.addEventListener("WE_UNSELECTED",onPermissionsChanged);
         }
         toolbarCheckbox.addEventListener("WE_SELECTED",onPreferencesChanged);
         toolbarCheckbox.addEventListener("WE_UNSELECTED",onPreferencesChanged);
         wiredInspectButton.addEventListener("WE_SELECTED",onPreferencesChanged);
         wiredInspectButton.addEventListener("WE_UNSELECTED",onPreferencesChanged);
         playtestCheckbox.addEventListener("WE_SELECTED",onPreferencesChanged);
         playtestCheckbox.addEventListener("WE_UNSELECTED",onPreferencesChanged);
         allNotificationsCheckbox.addEventListener("WE_SELECTED",onPreferencesChanged);
         allNotificationsCheckbox.addEventListener("WE_UNSELECTED",onPreferencesChanged);
         saveReloadButton.addEventListener("WME_CLICK",onClickReload);
         rollbackButton.addEventListener("WME_CLICK",onClickRollback);
         timezoneDropdown.addEventListener("WE_SELECTED",onSelectTimezone);
      }
      
      private function onClickRollback(param1:WindowMouseEvent) : void
      {
         controller.windowManager.confirm("${wiredmenu.settings.room_state.roll_back}","${wiredmenu.settings.room_state.roll_back.warning}",0,onRollbackConfirmed).titleBarColor = 13909337;
      }
      
      private function onRollbackConfirmed(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         if(param2.type == "WE_OK")
         {
            controller.send(new _SafeCls_581(true));
         }
         param1.dispose();
      }
      
      private function onClickReload(param1:WindowMouseEvent) : void
      {
         controller.send(new _SafeCls_581(false));
      }
      
      private function onWiredSettings(param1:_SafeCls_454) : void
      {
         var _loc2_:_SafeCls_1538 = param1.getParser();
         _SafeStr_2557 = _loc2_.modifyPermissionMask;
         _SafeStr_2666 = _loc2_.readPermissionMask;
         _SafeStr_2705 = _loc2_.timezone;
         updateLoadingState();
      }
      
      override protected function isDataReady() : Boolean
      {
         return _SafeStr_2557 != -1 && _SafeStr_2666 != -1 && _SafeStr_2705 != null;
      }
      
      private function requestData() : void
      {
         controller.send(new _SafeCls_561());
      }
      
      override public function permissionsUpdated() : void
      {
         updateButtonsUI();
      }
      
      override protected function initializeInterface() : void
      {
         updatePermissionsUI();
         updatePreferencesUI();
         updateTimezoneUI();
         updateButtonsUI();
      }
      
      private function onPermissionsChanged(param1:_SafeCls_5966) : void
      {
         if(_ignoringCheckboxEvents)
         {
            return;
         }
         var _loc3_:_SafeCls_6016 = param1.target as _SafeCls_6016;
         var _loc2_:int = int(_loc3_.id);
         var _loc5_:* = _loc3_.name.indexOf("modify_") == 0;
         var _loc4_:* = param1.type == "WE_SELECTED";
         if(_loc5_)
         {
            if(_loc4_)
            {
               _SafeStr_2557 |= 1 << _loc2_;
            }
            else
            {
               _SafeStr_2557 &= ~(1 << _loc2_);
            }
         }
         else if(_loc4_)
         {
            _SafeStr_2666 |= 1 << _loc2_;
         }
         else
         {
            _SafeStr_2666 &= ~(1 << _loc2_);
         }
         updatePermissionsUI();
         updateTimezoneUI();
         controller.send(new _SafeCls_922(_SafeStr_2557,_SafeStr_2666,_SafeStr_2705));
      }
      
      private function onSelectTimezone(param1:_SafeCls_5966) : void
      {
         if(_ignoringTimezoneEvents)
         {
            return;
         }
         var _loc2_:int = timezoneDropdown.selection;
         if(_loc2_ < 0 || _loc2_ >= timezoneDropdown.numMenuItems)
         {
            _SafeStr_2705 = "";
         }
         else
         {
            _SafeStr_2705 = timezoneDropdown.enumerateSelection()[_loc2_];
         }
         controller.send(new _SafeCls_922(_SafeStr_2557,_SafeStr_2666,_SafeStr_2705));
      }
      
      private function updateButtonsUI() : void
      {
         var _loc1_:Boolean = controller.isRoomOwnerOrStaff();
         var _loc2_:Boolean = controller.hasWritePermission;
         Util.disableSection(saveReloadButton,!_loc2_);
         Util.disableSection(rollbackButton,!_loc1_);
      }
      
      private function updateTimezoneUI() : void
      {
         _ignoringTimezoneEvents = true;
         var _loc2_:_SafeCls_6144 = timezoneDropdown;
         var _loc3_:String = controller.getProperty("wired.timezones");
         var _loc1_:Array = _loc3_ == null || _loc3_ == "" ? ["UTC"] : _loc3_.split(",");
         var _loc6_:Vector.<String> = new Vector.<String>();
         if(_SafeStr_2705 != "")
         {
            _loc6_.push(_SafeStr_2705);
         }
         var _loc5_:int = 0;
         while(0 < _loc1_.length)
         {
            var _loc4_:String = _loc1_[0];
            if(_loc4_ != _SafeStr_2705)
            {
               _loc6_.push(null);
            }
            _loc5_++;
         }
         _loc2_.populateWithVector(_loc6_);
         if(_loc6_.length > 0)
         {
            _loc2_.selection = 0;
         }
         Util.disableSection(_loc2_,_loc6_.length < 2 || !timezoneContainer.isEnabled());
         _ignoringTimezoneEvents = false;
      }
      
      private function updatePermissionsUI() : void
      {
         _ignoringCheckboxEvents = true;
         selectedModifyMask = _SafeStr_2557;
         selectedReadMask = _SafeStr_2666;
         var _loc2_:Boolean = controller.isRoomOwnerOrStaff();
         Util.disableSection(modifySettingsContainer,!_loc2_);
         Util.disableSection(readSettingsContainer,!_loc2_);
         Util.disableSection(timezoneContainer,!_loc2_);
         if(getModifyCheckbox(2).isSelected)
         {
            getModifyCheckbox(3).select();
            Util.disableSection(getModifyCheckbox(3));
         }
         if(getReadCheckbox(2).isSelected)
         {
            getReadCheckbox(3).select();
            Util.disableSection(getReadCheckbox(3));
         }
         if(getReadCheckbox(0).isSelected)
         {
            for each(var _loc4_ in READ_PERMISSION_OPTIONS)
            {
               if(_loc4_ != 0)
               {
                  var _loc3_:_SafeCls_6016 = getReadCheckbox(0);
                  null.select();
                  Util.disableSection(null);
               }
            }
         }
         for each(_loc4_ in MODIFY_PERMISSION_OPTIONS)
         {
            _loc3_ = getModifyCheckbox(0);
            if(null.isSelected)
            {
               var _loc1_:_SafeCls_6016 = getReadCheckbox(0);
               null.select();
               Util.disableSection(null);
            }
         }
         _ignoringCheckboxEvents = false;
      }
      
      public function updatePreferencesUI() : void
      {
         _ignoringCheckboxEvents = true;
         Util.select(toolbarCheckbox,controller.wiredMenuButton);
         Util.select(wiredInspectButton,controller.wiredInspectButton);
         Util.select(playtestCheckbox,controller.playTestMode);
         Util.select(allNotificationsCheckbox,controller.showAllNotifications);
         _ignoringCheckboxEvents = false;
      }
      
      private function onPreferencesChanged(param1:_SafeCls_5966) : void
      {
         if(_ignoringCheckboxEvents)
         {
            return;
         }
         controller.wiredMenuButton = toolbarCheckbox.isSelected;
         controller.wiredInspectButton = wiredInspectButton.isSelected;
         controller.setPlayTestMode(playtestCheckbox.isSelected,true);
         controller.showAllNotifications = allNotificationsCheckbox.isSelected;
         controller.sendPreferences();
      }
      
      private function get modifySettingsContainer() : _SafeCls_5986
      {
         return container.findChildByName("modify_settings_container") as _SafeCls_5986;
      }
      
      private function get readSettingsContainer() : _SafeCls_5986
      {
         return container.findChildByName("read_settings_container") as _SafeCls_5986;
      }
      
      private function get timezoneContainer() : _SafeCls_5986
      {
         return container.findChildByName("timezone_container") as _SafeCls_5986;
      }
      
      private function get toolbarCheckbox() : _SafeCls_6016
      {
         return container.findChildByName("preference_toolbar_checkbox") as _SafeCls_6016;
      }
      
      private function get wiredInspectButton() : _SafeCls_6016
      {
         return container.findChildByName("preference_inspect_button_checkbox") as _SafeCls_6016;
      }
      
      private function get playtestCheckbox() : _SafeCls_6016
      {
         return container.findChildByName("preference_playtest_checkbox") as _SafeCls_6016;
      }
      
      private function get allNotificationsCheckbox() : _SafeCls_6016
      {
         return container.findChildByName("preference_all_notifications_checkbox") as _SafeCls_6016;
      }
      
      private function getModifyCheckbox(param1:int) : _SafeCls_6016
      {
         return container.findChildByName("modify_" + param1 + "_checkbox") as _SafeCls_6016;
      }
      
      private function getReadCheckbox(param1:int) : _SafeCls_6016
      {
         return container.findChildByName("read_" + param1 + "_checkbox") as _SafeCls_6016;
      }
      
      private function get timezoneDropdown() : _SafeCls_6144
      {
         return container.findChildByName("timezone_picker") as _SafeCls_6144;
      }
      
      private function get saveReloadButton() : _SafeCls_5973
      {
         return container.findChildByName("reload_room_btn") as _SafeCls_5973;
      }
      
      private function get rollbackButton() : _SafeCls_5973
      {
         return container.findChildByName("roll_back_btn") as _SafeCls_5973;
      }
      
      private function get selectedModifyMask() : int
      {
         var _loc1_:_SafeCls_6016 = null;
         for each(var _loc2_ in MODIFY_PERMISSION_OPTIONS)
         {
            _loc1_ = getModifyCheckbox(_loc2_);
            if(_loc1_.isSelected)
            {
               var _loc3_:* = 0 | 1 << _loc2_;
            }
         }
         return 0;
      }
      
      private function get selectedReadMask() : int
      {
         var _loc1_:_SafeCls_6016 = null;
         for each(var _loc2_ in READ_PERMISSION_OPTIONS)
         {
            _loc1_ = getReadCheckbox(_loc2_);
            if(_loc1_.isSelected)
            {
               var _loc3_:* = 0 | 1 << _loc2_;
            }
         }
         return 0;
      }
      
      private function set selectedModifyMask(param1:int) : void
      {
         var _loc2_:_SafeCls_6016 = null;
         for each(var _loc3_ in MODIFY_PERMISSION_OPTIONS)
         {
            _loc2_ = getModifyCheckbox(_loc3_);
            Util.select(_loc2_,(param1 & 1 << _loc3_) != 0);
         }
      }
      
      private function set selectedReadMask(param1:int) : void
      {
         var _loc2_:_SafeCls_6016 = null;
         for each(var _loc3_ in READ_PERMISSION_OPTIONS)
         {
            _loc2_ = getReadCheckbox(_loc3_);
            Util.select(_loc2_,(param1 & 1 << _loc3_) != 0);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_454 = "_-um"
 * @identifier _SafeCls_561 = "_-J2k"
 * @identifier _SafeCls_581 = "_-42l"
 * @identifier _SafeCls_922 = "_-Jw"
 * @identifier _SafeCls_1538 = "_-ko"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafeStr_2557 = "_-G1e"
 * @identifier _SafeStr_2666 = "_-DA"
 * @identifier _SafeStr_2705 = "_-n1f"
 */
