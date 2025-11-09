package com.sulake.habbo.roomevents
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_334;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.ISelectedRoomObjectData;
   import com.sulake.habbo.room._SafeCls_4289;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_setup.UserDefinedRoomEventsCtrl;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6035;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePickerHelper;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboRoomUI;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import com.sulake.iid.IIDWiredMenuController;
   import flash.display.BitmapData;
   
   public class HabboUserDefinedRoomEvents extends _SafeCls_54 implements IHabboUserDefinedRoomEvents
   {
      
      private var _windowManager:_SafeCls_4295;
      
      private var _communication:_SafeCls_59;
      
      private var _toolbar:IHabboToolbar;
      
      private var _localization:_SafeCls_52;
      
      private var _notifications:_SafeCls_4763;
      
      private var _SafeStr_7958:_SafeCls_6035;
      
      private var _SafeStr_7793:_SafeCls_5969;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_7276:IRoomSession;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _userName:String;
      
      private var _SafeStr_6902:WiredMenuController;
      
      private var _roomUI:IRoomUI;
      
      private var _SafeStr_7985:WiredVariablesSynchronizer;
      
      private var _SafeStr_7978:WiredEnvironment;
      
      private var _SafeStr_9704:NewVariablePickerHelper;
      
      public function HabboUserDefinedRoomEvents(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_7958 = new UserDefinedRoomEventsCtrl(this);
         _SafeStr_7985 = new WiredVariablesSynchronizer(this);
         _SafeStr_7978 = new WiredEnvironment(this);
         _SafeStr_6902 = new WiredMenuController(this,param1,0,param3);
         _SafeStr_9704 = new NewVariablePickerHelper(this);
         param1.attachComponent(_SafeStr_6902,[new IIDWiredMenuController()]);
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_4763):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },true,[{
            "type":"REOE_ADDED",
            "callback":roomObjectAddedHandler
         }]),new ComponentDependency(new IIDHabboRoomSessionManager(),null,false,[{
            "type":"RSE_CREATED",
            "callback":roomSessionStateEventHandler
         },{
            "type":"RSE_STARTED",
            "callback":roomSessionStateEventHandler
         },{
            "type":"RSE_ENDED",
            "callback":roomSessionStateEventHandler
         }]),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboRoomUI(),function(param1:IRoomUI):void
         {
            _roomUI = param1;
         },false),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },false,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":onHabboToolbarEvent
         }])]);
      }
      
      private function roomObjectAddedHandler(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:int = param1.objectId;
         var _loc3_:int = param1.category;
         switch(_loc3_ - 10)
         {
            case 0:
               _SafeStr_7958.stuffAdded(_loc2_);
               break;
            case 10:
               _SafeStr_7958.stuffAdded(-_loc2_);
         }
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_7793 = new _SafeCls_5969(this);
         _roomEngine.events.addEventListener("REE_DISPOSED",onRoomEngineEvent);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_7793 != null)
         {
            _SafeStr_7793.dispose();
            _SafeStr_7793 = null;
         }
         if(_SafeStr_7985 != null)
         {
            _SafeStr_7985.dispose();
            _SafeStr_7985 = null;
         }
         if(_SafeStr_7978 != null)
         {
            _SafeStr_7978.dispose();
            _SafeStr_7978 = null;
         }
         super.dispose();
      }
      
      public function stuffSelected(param1:int) : void
      {
         var _loc2_:ISelectedRoomObjectData = (_roomEngine as _SafeCls_4289).getPlacedObjectData(roomId);
         if(_loc2_ && _loc2_.id == -param1)
         {
            (_roomEngine as _SafeCls_4289).setPlacedObjectData(roomId,null);
            return;
         }
         _SafeStr_7958.stuffSelected(param1);
         _SafeStr_6902.furniSelected(param1);
      }
      
      public function userSelected(param1:int) : void
      {
         if(hasClickUserWired())
         {
            send(new _SafeCls_334(param1));
         }
         _SafeStr_6902.userSelected(param1);
      }
      
      public function showInspectButton() : Boolean
      {
         return _SafeStr_6902.isEnabled && _SafeStr_6902.hasReadPermission && wiredMenu.wiredInspectButton;
      }
      
      public function showToolbarMenuButton() : Boolean
      {
         return _SafeStr_6902.isEnabled && _SafeStr_6902.hasReadPermission && wiredMenu.wiredMenuButton;
      }
      
      public function get wiredWhisperDisabled() : Boolean
      {
         return _SafeStr_6902.wiredWhisperDisabled;
      }
      
      public function set wiredWhisperDisabled(param1:Boolean) : void
      {
         _SafeStr_6902.wiredWhisperDisabled = param1;
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type != "HTE_TOOLBAR_CLICK")
         {
            return;
         }
         if(param1.iconId == "HTIE_ICON_WIRED_MENU")
         {
            _SafeStr_6902.toggleView();
         }
      }
      
      public function send(param1:IMessageComposer, param2:Boolean = false) : void
      {
         _communication.connection.send(param1);
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_5959
      {
         var _loc4_:IAsset = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:_SafeCls_5959 = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1 + "_xml");
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = _windowManager.buildFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
         }
         return _loc3_;
      }
      
      public function refreshButton(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:Function, param5:int, param6:String = null) : void
      {
         if(!param6)
         {
            param6 = param2;
         }
         var _loc7_:_SafeCls_6139 = param1.findChildByName(param2) as _SafeCls_6139;
         if(!param3)
         {
            _loc7_.visible = false;
         }
         else
         {
            prepareButton(_loc7_,param6,param4,param5);
            _loc7_.visible = true;
         }
      }
      
      private function prepareButton(param1:_SafeCls_6139, param2:String, param3:Function, param4:int) : void
      {
         param1.id = param4;
         param1.procedure = param3;
         if(param1.bitmap != null)
         {
            return;
         }
         param1.bitmap = getButtonImage(param2);
         param1.width = param1.bitmap.width;
         param1.height = param1.bitmap.height;
      }
      
      public function getButtonImage(param1:String, param2:String = "_png") : BitmapData
      {
         var _loc4_:String = param1 + param2;
         var _loc6_:IAsset = assets.getAssetByName(_loc4_);
         var _loc5_:BitmapDataAsset = BitmapDataAsset(_loc6_);
         var _loc3_:BitmapData = BitmapData(_loc5_.content);
         return _loc3_.clone();
      }
      
      public function get wiredCtrl() : _SafeCls_6035
      {
         return _SafeStr_7958;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      private function roomSessionStateEventHandler(param1:RoomSessionEvent) : void
      {
         if(_roomEngine == null)
         {
            return;
         }
         switch(param1.type)
         {
            case "RSE_CREATED":
            case "RSE_STARTED":
            case "RSE_ENDED":
               _SafeStr_7276 = param1.session;
         }
      }
      
      public function get roomId() : int
      {
         return _SafeStr_7276 ? _SafeStr_7276.roomId : 0;
      }
      
      public function get roomSession() : IRoomSession
      {
         return _SafeStr_7276;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function set userName(param1:String) : void
      {
         _userName = param1;
      }
      
      public function get wiredMenu() : WiredMenuController
      {
         return _SafeStr_6902;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      private function onRoomEngineEvent(param1:RoomEngineEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.type == "REE_DISPOSED")
         {
            _SafeStr_7985.clear();
            _SafeStr_7978.clear();
            _SafeStr_7958.close();
         }
      }
      
      public function get roomUI() : IRoomUI
      {
         return _roomUI;
      }
      
      public function get roomDesktop() : IRoomDesktop
      {
         return _roomUI.desktop;
      }
      
      public function get notifications() : _SafeCls_4763
      {
         return _notifications;
      }
      
      public function get variablesSynchronizer() : WiredVariablesSynchronizer
      {
         return _SafeStr_7985;
      }
      
      public function hasClickUserWired() : Boolean
      {
         return _SafeStr_7978.hasClickUserWired;
      }
      
      public function switchPlayTestMode() : void
      {
         _SafeStr_6902.setPlayTestMode(!_SafeStr_6902.playTestMode,true,true);
      }
      
      public function resetCache() : void
      {
         _SafeStr_7958.clearCache();
      }
      
      public function get variablePickerHelper() : NewVariablePickerHelper
      {
         return _SafeStr_9704;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_334 = "_-QC"
 * @identifier _SafeCls_4289 = "_-HS"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6035 = "_-I22"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6902 = "_-J26"
 * @identifier _SafeStr_7276 = "_-cC"
 * @identifier _SafeStr_7793 = "_-N2Q"
 * @identifier _SafeStr_7958 = "_-p1B"
 * @identifier _SafeStr_7978 = "_-VS"
 * @identifier _SafeStr_7985 = "_-p1e"
 * @identifier _SafeStr_9704 = "_-b1c"
 */
