package com.sulake.habbo.roomevents.wired_menu
{
   import _SafePkg_314._SafeCls_313;
   import _SafePkg_1232._SafeCls_1231;
   import _SafePkg_664._SafeCls_1003;
   import _SafePkg_218._SafeCls_217;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_882;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_1892;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.WiredVariablesSynchronizer;
   import com.sulake.habbo.roomevents.events.WiredMenuEvent;
   import com.sulake.habbo.roomevents.wired_menu.roomlogs.WiredRoomLogListController;
   import com.sulake.habbo.roomevents.wired_menu.roomlogs.WiredRoomLogsConfig;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuTabConfigs;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection.WiredMenuInspectionTab;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_settings.WiredMenuSettingsTab;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview.WiredMenuOverviewTab;
   import com.sulake.habbo.roomevents.wired_menu.variables_management.detail.VariableManagementDetailController;
   import com.sulake.habbo.roomevents.wired_menu.variables_management.overview.VariableManagementOverviewController;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class WiredMenuController extends _SafeCls_54 implements ILinkEventTracker, _SafeCls_5968, _SafeCls_47
   {
      
      private var _communicationManager:_SafeCls_59;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_6543:WiredMenuView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_2633:Boolean;
      
      private var _SafeStr_2579:Boolean;
      
      private var _SafeStr_8651:VariableManagementOverviewController;
      
      private var _SafeStr_8618:VariableManagementDetailController;
      
      private var _SafeStr_7355:WiredRoomLogListController;
      
      private var _SafeStr_2560:Boolean;
      
      private var _SafeStr_2589:Boolean;
      
      private var _SafeStr_2554:Boolean;
      
      private var _SafeStr_2754:Boolean;
      
      private var _SafeStr_2594:Boolean;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function WiredMenuController(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_65, param3:uint = 0, param4:_SafeCls_55 = null)
      {
         super(param2,param3,param4);
         _roomEvents = param1;
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_217(onWiredPermissions));
         _messageEvents.push(new _SafeCls_313(onAccountPreferences));
         _messageEvents.push(new _SafeCls_1003(onControllerMessageEvent));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
         _SafeStr_8651 = new VariableManagementOverviewController(param1,param2,0,param4);
         _SafeStr_8618 = new VariableManagementDetailController(param1,param2,0,param4);
         _SafeStr_7355 = new WiredRoomLogListController(param1,param2,0,param4);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false,[{
            "type":"REE_DISPOSED",
            "callback":roomEventHandler
         }]),new ComponentDependency(new IIDHabboRoomSessionManager(),null,false,[{
            "type":"RSE_STARTED",
            "callback":roomSessionEventHandler
         }]),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderManager = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "wiredmenu/";
      }
      
      public function linkReceived(param1:String) : void
      {
         if(!isEnabled || !hasReadPermission)
         {
            windowManager.alert("${wiredmenu.invalid_room.title}","${wiredmenu.invalid_room.desc}",0,null);
            return;
         }
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            showView();
            if(_loc2_.length >= 3)
            {
               view.selectTab(_loc2_[2]);
               if(_loc2_[2] == WiredMenuTabConfigs.TAB_INSPECTION_ID)
               {
                  routeInspectionLink(param1);
               }
               else if(_loc2_[2] == WiredMenuTabConfigs.TAB_OVERVIEW_ID)
               {
                  routeOverviewLink(param1);
               }
            }
         }
         if(_loc2_[1] == "logs")
         {
            if(!isShowing())
            {
               showView();
               view.selectTab(WiredMenuTabConfigs.TAB_MONITOR_ID);
            }
            if(_SafeStr_7355.view == null || !_SafeStr_7355.view.isShowing())
            {
               _SafeStr_7355.send(new _SafeCls_1231(1,WiredRoomLogsConfig.PAGE_SIZE,-1,-1,""));
            }
            else
            {
               _SafeStr_7355.view.activate();
            }
         }
      }
      
      public function routeInspectionLink(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 5)
         {
            return;
         }
         var _loc3_:WiredMenuInspectionTab = view.activeTab as WiredMenuInspectionTab;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:int = parseInt(_loc2_[4]);
         if(_loc2_[3] == String(WiredInputSourcePicker._SafeStr_6632))
         {
            _loc3_.inspectFurni(_loc4_,true);
         }
         else if(_loc2_[3] == String(WiredInputSourcePicker.USER_SOURCE))
         {
            _loc3_.inspectUser(_loc4_,true);
         }
      }
      
      public function routeOverviewLink(param1:String) : void
      {
         var _loc3_:Array = param1.split("/");
         if(_loc3_.length < 4)
         {
            return;
         }
         var _loc2_:WiredMenuOverviewTab = view.activeTab as WiredMenuOverviewTab;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:String = _loc3_[3];
         _loc2_.jumpToVariableByName(_loc4_);
      }
      
      public function toggleView() : void
      {
         if(isShowing())
         {
            hideView();
         }
         else
         {
            showView();
         }
      }
      
      private function showView() : void
      {
         if(!isEnabled || !hasReadPermission)
         {
            return;
         }
         if(!_SafeStr_6543 || _SafeStr_6543.disposed)
         {
            _SafeStr_6543 = new WiredMenuView(this,_windowManager);
            _SafeStr_6543.initialize();
         }
         _SafeStr_6543.show();
      }
      
      private function hideView() : void
      {
         if(!_SafeStr_6543 || _SafeStr_6543.disposed)
         {
            return;
         }
         _SafeStr_6543.hide();
      }
      
      private function isShowing() : Boolean
      {
         return _SafeStr_6543 != null && !_SafeStr_6543.disposed && _SafeStr_6543.isShowing();
      }
      
      public function get isEnabled() : Boolean
      {
         return getBoolean("wired.menu.enabled");
      }
      
      public function isRoomOwnerOrStaff() : Boolean
      {
         var _loc3_:IRoomSession = _roomEvents.roomSession;
         if(_loc3_ == null)
         {
            return false;
         }
         var _loc2_:Boolean = _sessionDataManager.hasSecurity(4);
         var _loc1_:Boolean = _roomEvents.roomSession.isRoomOwner;
         return _loc2_ || _loc1_;
      }
      
      public function get hasReadPermission() : Boolean
      {
         if(isRoomOwnerOrStaff())
         {
            return true;
         }
         return _SafeStr_2579;
      }
      
      public function get hasWritePermission() : Boolean
      {
         if(isRoomOwnerOrStaff())
         {
            return true;
         }
         return _SafeStr_2633;
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      private function roomEventHandler(param1:RoomEngineEvent) : void
      {
         if(_roomEngine == null)
         {
            return;
         }
         var _loc2_:* = param1.type;
         if("REE_DISPOSED" === _loc2_)
         {
            if(_SafeStr_6543 != null)
            {
               _SafeStr_6543.dispose();
               _SafeStr_6543 = null;
            }
         }
      }
      
      private function onWiredPermissions(param1:_SafeCls_217) : void
      {
         var _loc2_:_SafeCls_1892 = param1.getParser();
         _SafeStr_2633 = _loc2_.canModify;
         _SafeStr_2579 = _loc2_.canRead;
         if(_SafeStr_6543 != null && !_SafeStr_6543.disposed)
         {
            if(!_SafeStr_2579)
            {
               _SafeStr_6543.dispose();
               _SafeStr_6543 = null;
            }
            else
            {
               _SafeStr_6543.permissionsUpdated();
            }
         }
      }
      
      private function onAccountPreferences(param1:_SafeCls_313) : void
      {
         _SafeStr_2560 = param1.getParser().wiredMenuButton;
         _SafeStr_2589 = param1.getParser().wiredInspectButton;
         setPlayTestMode(param1.getParser().playTestMode);
         _SafeStr_2754 = param1.getParser().wiredWhisperDisabled;
         _SafeStr_2594 = param1.getParser().showAllNotifications;
      }
      
      private function onControllerMessageEvent(param1:IMessageEvent) : void
      {
         var _loc2_:IRoomSession = roomEvents.roomSession;
         if(_loc2_ != null && _SafeStr_2554)
         {
            roomEvents.notifications.addItem(localizationManager.getLocalization("wiredmenu.settings.preferences.notification.playtest"),"info","icon_wired_notification_png","wiredmenu/open/settings");
         }
      }
      
      private function roomSessionEventHandler(param1:RoomSessionEvent) : void
      {
         if(param1.type != "RSE_STARTED")
         {
            return;
         }
         param1.session.playTestMode = _SafeStr_2554;
      }
      
      public function get wiredMenuButton() : Boolean
      {
         return _SafeStr_2560;
      }
      
      public function set wiredMenuButton(param1:Boolean) : void
      {
         _SafeStr_2560 = param1;
         roomEvents.events.dispatchEvent(new WiredMenuEvent("WIRED_MENU_BUTTON_PREFERENCE_CHANGED"));
      }
      
      public function get wiredInspectButton() : Boolean
      {
         return _SafeStr_2589;
      }
      
      public function get showAllNotifications() : Boolean
      {
         return _SafeStr_2594;
      }
      
      public function get wiredWhisperDisabled() : Boolean
      {
         return _SafeStr_2754;
      }
      
      public function set wiredWhisperDisabled(param1:Boolean) : void
      {
         _SafeStr_2754 = param1;
         sendPreferences();
      }
      
      public function set wiredInspectButton(param1:Boolean) : void
      {
         _SafeStr_2589 = param1;
      }
      
      public function set showAllNotifications(param1:Boolean) : void
      {
         _SafeStr_2594 = param1;
      }
      
      public function get playTestMode() : Boolean
      {
         return _SafeStr_2554;
      }
      
      public function setPlayTestMode(param1:Boolean, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc6_:IRoomSession = roomEvents.roomSession;
         if(_loc6_ != null)
         {
            _loc6_.playTestMode = param1;
         }
         if(_SafeStr_2554 != param1 && param2)
         {
            _SafeStr_2554 = param1;
            var _loc5_:String = "wiredmenu.settings.preferences.notification.playtest." + (param1 ? "enabled" : "disabled");
            roomEvents.notifications.addItem(localizationManager.getLocalization(null),"info","icon_wired_notification_png","wiredmenu/open/settings");
            if(param3)
            {
               sendPreferences();
               if(_SafeStr_6543 != null)
               {
                  var _loc4_:WiredMenuSettingsTab = _SafeStr_6543.activeTab as WiredMenuSettingsTab;
                  if(_loc4_ == null)
                  {
                     return;
                  }
                  null.updatePreferencesUI();
               }
            }
         }
      }
      
      public function furniSelected(param1:int) : void
      {
         if(!isEnabled || _SafeStr_6543 == null || _SafeStr_6543.disposed)
         {
            return;
         }
         if(_SafeStr_6543.activeTabId == WiredMenuTabConfigs.TAB_INSPECTION_ID)
         {
            (_SafeStr_6543.activeTab as WiredMenuInspectionTab).inspectFurni(param1);
         }
      }
      
      public function userSelected(param1:int) : void
      {
         if(!isEnabled || _SafeStr_6543 == null || _SafeStr_6543.disposed)
         {
            return;
         }
         if(_SafeStr_6543.activeTabId == WiredMenuTabConfigs.TAB_INSPECTION_ID)
         {
            (_SafeStr_6543.activeTab as WiredMenuInspectionTab).inspectUser(param1);
         }
      }
      
      public function sendPreferences() : void
      {
         send(new _SafeCls_882(wiredMenuButton,wiredInspectButton,playTestMode,wiredWhisperDisabled,showAllNotifications));
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         _SafeStr_2472 = true;
         if(_SafeStr_8651)
         {
            _SafeStr_8651.dispose();
            _SafeStr_8651 = null;
         }
         if(_SafeStr_8618)
         {
            _SafeStr_8618.dispose();
            _SafeStr_8618 = null;
         }
         if(_SafeStr_7355)
         {
            _SafeStr_7355.dispose();
            _SafeStr_7355 = null;
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _communicationManager = null;
         _sessionDataManager = null;
         _windowManager = null;
         _localizationManager = null;
         _roomEngine = null;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get communicationManager() : _SafeCls_59
      {
         return _communicationManager;
      }
      
      public function get localizationManager() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get view() : WiredMenuView
      {
         return _SafeStr_6543;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function get variablesSynchronizer() : WiredVariablesSynchronizer
      {
         return _roomEvents.variablesSynchronizer;
      }
      
      public function get roomLogListController() : WiredRoomLogListController
      {
         return _SafeStr_7355;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_217 = "_-L2i"
 * @identifier _SafeCls_313 = "_-T1f"
 * @identifier _SafeCls_882 = "_-b1s"
 * @identifier _SafeCls_1003 = "_-N2J"
 * @identifier _SafeCls_1231 = "_-E1r"
 * @identifier _SafeCls_1892 = "_-zl"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_5968 = "_-o1k"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafePkg_314 = "_-21r"
 * @identifier _SafePkg_664 = "_-T1b"
 * @identifier _SafePkg_1232 = "_-Ku"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2554 = "_-42G"
 * @identifier _SafeStr_2560 = "_-R1Z"
 * @identifier _SafeStr_2579 = "_-G2V"
 * @identifier _SafeStr_2589 = "_-Y1E"
 * @identifier _SafeStr_2594 = "_-1I"
 * @identifier _SafeStr_2633 = "_-X1V"
 * @identifier _SafeStr_2754 = "_-z4"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6632 = "_-81Y"
 * @identifier _SafeStr_7355 = "_-g12"
 * @identifier _SafeStr_8618 = "_-Z1u"
 * @identifier _SafeStr_8651 = "_-D2U"
 */
