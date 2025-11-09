package com.sulake.habbo.roomevents.wired_menu.variables_management.detail
{
   import _SafePkg_1458.WiredUserPermanentVariablesList;
   import _SafePkg_1458._SafeCls_1795;
   import _SafePkg_1458._SafeCls_1457;
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_201._SafeCls_200;
   import _SafePkg_201._SafeCls_1279;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.utils.Dictionary;
   
   public class VariableManagementDetailController extends _SafeCls_54 implements IVariableManagementDetailController
   {
      
      private var _communicationManager:_SafeCls_59;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6543:VariableManagementDetailView;
      
      private var _SafeStr_2158:WiredUserPermanentVariablesList;
      
      private var _SafeStr_7684:Dictionary = new Dictionary();
      
      public function VariableManagementDetailController(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_65, param3:uint = 0, param4:_SafeCls_55 = null)
      {
         super(param2,param3,param4);
         _roomEvents = param1;
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_1279(onGetData));
         _messageEvents.push(new _SafeCls_200(onGetResult));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
      }
      
      private function onGetData(param1:_SafeCls_1279) : void
      {
         var event:_SafeCls_1279 = param1;
         var parser:_SafeCls_1457 = event.getParser();
         roomEvents.variablesSynchronizer.getAllVariables((function():*
         {
            var variablesReceived:Function;
            return variablesReceived = function(param1:Vector.<WiredVariable>):void
            {
               initializeData(param1,parser.list);
            };
         })());
      }
      
      private function initializeData(param1:Vector.<WiredVariable>, param2:WiredUserPermanentVariablesList) : void
      {
         _SafeStr_2158 = param2;
         _SafeStr_7684 = new Dictionary();
         for each(var _loc3_ in param1)
         {
            _SafeStr_7684[_loc3_.variableId] = _loc3_;
         }
         dataIsReady();
      }
      
      private function dataIsReady() : void
      {
         if(_SafeStr_6543 == null)
         {
            _SafeStr_6543 = new VariableManagementDetailView(this,_windowManager);
         }
         _SafeStr_6543.displayNewData();
         if(!_SafeStr_6543.isShowing())
         {
            _SafeStr_6543.show();
         }
      }
      
      private function onGetResult(param1:_SafeCls_200) : void
      {
         var _loc2_:_SafeCls_1795 = param1.getParser();
         var _loc3_:Boolean = _loc2_.success;
         if(!_loc3_)
         {
            _roomEvents.notifications.addItem("${wiredmenu.variable_management_detail.notification.modification_failed}","wired");
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),setWindowManager),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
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
         }])]);
      }
      
      private function roomSessionEventHandler(param1:RoomSessionEvent) : void
      {
      }
      
      private function setWindowManager(param1:_SafeCls_4295) : void
      {
         _windowManager = param1;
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
               _SafeStr_6543.hide();
            }
         }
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
      
      public function get localizationManager() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get data() : WiredUserPermanentVariablesList
      {
         return _SafeStr_2158;
      }
      
      public function get view() : VariableManagementDetailView
      {
         return _SafeStr_6543;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function get variablesById() : Dictionary
      {
         return _SafeStr_7684;
      }
      
      override public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      override public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _SafeStr_2158 = null;
         _communicationManager = null;
         _localizationManager = null;
         _sessionDataManager = null;
         _windowManager = null;
         _roomEngine = null;
         _roomEvents = null;
         _disposed = true;
         super.dispose();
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
 * @identifier _SafeCls_200 = "_-18"
 * @identifier _SafeCls_1279 = "_-G1O"
 * @identifier _SafeCls_1457 = "_-M1s"
 * @identifier _SafeCls_1795 = "_-H2q"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafePkg_201 = "_-ac"
 * @identifier _SafePkg_1458 = "_-31P"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7684 = "_-32m"
 */
