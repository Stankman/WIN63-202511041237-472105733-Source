package com.sulake.habbo.session
{
   import _SafePkg_759._SafeCls_758;
   import _SafePkg_199._SafeCls_1165;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.session.handler.AvatarEffectsHandler;
   import com.sulake.habbo.session.handler.BaseHandler;
   import com.sulake.habbo.session.handler.GenericErrorHandler;
   import com.sulake.habbo.session.handler.PetPackageHandler;
   import com.sulake.habbo.session.handler.PollHandler;
   import com.sulake.habbo.session.handler.PresentHandler;
   import com.sulake.habbo.session.handler.RoomChatHandler;
   import com.sulake.habbo.session.handler.RoomDataHandler;
   import com.sulake.habbo.session.handler.RoomDimmerPresetsHandler;
   import com.sulake.habbo.session.handler.RoomPermissionsHandler;
   import com.sulake.habbo.session.handler.RoomSessionHandler;
   import com.sulake.habbo.session.handler.RoomUsersHandler;
   import com.sulake.habbo.session.handler.WordQuizHandler;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.iid.*;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.Vector3d;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.system.System;
   
   public class RoomSessionManager extends _SafeCls_54 implements IRoomSessionManager, IRoomHandlerListener
   {
      
      public static const _SafeStr_9784:uint = 2;
      
      public static const SETUP_WITHOUT_TRACKING:uint = 3;
      
      public static const _SafeStr_10320:uint = 4;
      
      private static const _SafeStr_10417:Number = 0.26;
      
      private var _communication:_SafeCls_59 = null;
      
      private var _handlers:Array = null;
      
      private var _SafeStr_9356:Boolean = false;
      
      private var _SafeStr_6790:_SafeCls_58 = null;
      
      private var _SafeStr_8566:RoomSession;
      
      private var _SafeStr_8045:Boolean = false;
      
      private var _habboTracking:_SafeCls_4304;
      
      private var _roomEngine:IRoomEngine;
      
      private var _freeFlowChat:_SafeCls_4303;
      
      private var _SafeStr_9834:Boolean;
      
      private var _avatarRenderer:_SafeCls_4301;
      
      private var _SafeStr_8685:Boolean;
      
      private var _SafeStr_7814:Array;
      
      private var _SafeStr_9488:RoomSession;
      
      public function RoomSessionManager(param1:_SafeCls_65, param2:uint = 0)
      {
         super(param1,param2);
         _SafeStr_8685 = (param2 & 1) != 0;
         _handlers = [];
         _SafeStr_6790 = new _SafeCls_58();
      }
      
      public function get initialized() : Boolean
      {
         return allRequiredDependenciesInjected && _SafeStr_9356;
      }
      
      public function get sessionStarting() : Boolean
      {
         return _SafeStr_8045;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         },(flags & 2) == 0),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _habboTracking = param1;
         },(flags & 3) == 0),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_4303):void
         {
            _freeFlowChat = param1;
         },false),new ComponentDependency(new IIDHabboConfigurationManager(),null),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },(flags & 4) == 0,[{
            "type":"REE_ENGINE_INITIALIZED",
            "callback":onRoomEngineInitialized
         }]),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderer = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         createHandlers();
         if(_SafeStr_8685 && _communication != null)
         {
            _communication.addHabboConnectionMessageEvent(new _SafeCls_1165(onRoomVisualizationSettings));
         }
         executePendingSessionRequest();
      }
      
      override public function dispose() : void
      {
         var _loc4_:String = null;
         var _loc2_:RoomSession = null;
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_47 = null;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6790)
         {
            while(_SafeStr_6790.length > 0)
            {
               _loc4_ = _SafeStr_6790.getKey(0) as String;
               _loc2_ = _SafeStr_6790.remove(_loc4_) as RoomSession;
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
            }
            _SafeStr_6790.dispose();
            _SafeStr_6790 = null;
         }
         if(_handlers)
         {
            _loc3_ = 0;
            while(_loc3_ < _handlers.length)
            {
               _loc1_ = _handlers[_loc3_] as _SafeCls_47;
               if(_loc1_)
               {
                  _loc1_.dispose();
               }
               _loc3_++;
            }
            _handlers = null;
         }
         super.dispose();
      }
      
      private function onRoomEngineInitialized(param1:RoomEngineEvent) : void
      {
         _SafeStr_9356 = true;
         executePendingSessionRequest();
      }
      
      private function createHandlers() : void
      {
         var _loc1_:IConnection = null;
         if(_communication)
         {
            _loc1_ = _communication.connection;
            _handlers.push(new RoomSessionHandler(_loc1_,this));
            _handlers.push(new RoomChatHandler(_loc1_,this));
            _handlers.push(new RoomUsersHandler(_loc1_,this));
            _handlers.push(new RoomPermissionsHandler(_loc1_,this));
            _handlers.push(new AvatarEffectsHandler(_loc1_,this));
            _handlers.push(new RoomDataHandler(_loc1_,this));
            _handlers.push(new PresentHandler(_loc1_,this));
            _handlers.push(new GenericErrorHandler(_loc1_,this));
            _handlers.push(new PollHandler(_loc1_,this));
            _handlers.push(new WordQuizHandler(_loc1_,this));
            _handlers.push(new RoomDimmerPresetsHandler(_loc1_,this));
            _handlers.push(new PetPackageHandler(_loc1_,this));
         }
      }
      
      private function executePendingSessionRequest() : void
      {
         if(initialized && _SafeStr_8566 != null)
         {
            createSession(_SafeStr_8566);
            _SafeStr_8566 = null;
         }
      }
      
      private function onRoomVisualizationSettings(param1:_SafeCls_1165) : void
      {
         if(_SafeStr_9834 || !_SafeStr_8685)
         {
            return;
         }
         _SafeStr_9834 = true;
         var _loc5_:IRoomSession = getSession(0);
         if(_loc5_ != null)
         {
            var _loc3_:int = 1;
            var _loc8_:int = 2;
            var _loc2_:int = 2;
            var _loc6_:int = 1024;
            var _loc9_:int = 768;
            var _loc4_:DisplayObject = _roomEngine.createRoomCanvas(_loc5_.roomId,0,0,0,64);
            if(_loc4_ != null)
            {
               context.displayObjectContainer.addChild(null);
               context.displayObjectContainer.addEventListener("resize",onResize);
               _roomEngine.setRoomCanvasMask(_loc5_.roomId,0,true);
               var _loc7_:IRoomGeometry = _roomEngine.getRoomCanvasGeometry(_loc5_.roomId,0);
               if(_loc7_ != null)
               {
                  null.adjustLocation(new Vector3d(0,0,0),30);
               }
               _roomEngine.setRoomCanvasScreenOffset(_loc5_.roomId,0,new Point(0,-400));
            }
            if(_freeFlowChat != null && _freeFlowChat.displayObject)
            {
               context.displayObjectContainer.addChild(_freeFlowChat.displayObject);
            }
         }
      }
      
      private function onResize(param1:Event) : void
      {
         if(!_SafeStr_8685)
         {
            return;
         }
         var _loc2_:IRoomSession = getSession(0);
         if(_loc2_ == null)
         {
            return;
         }
         _roomEngine.modifyRoomCanvas(_loc2_.roomId,1,context.displayObjectContainer.width,context.displayObjectContainer.height);
      }
      
      public function gotoRoom(param1:int, param2:String = "", param3:String = "", param4:Boolean = false) : Boolean
      {
         var _loc5_:RoomSession = new RoomSession();
         _loc5_.roomId = param1;
         _loc5_.roomPassword = param2;
         _loc5_.roomResources = param3;
         _loc5_.skipOpc = param4;
         _loc5_.habboTracking = _habboTracking;
         return createSession(_loc5_);
      }
      
      public function gotoRoomNetwork(param1:int, param2:int) : Boolean
      {
         var _loc3_:RoomSession = new RoomSession();
         _loc3_.roomId = 1;
         _loc3_.roomPassword = "";
         _loc3_.habboTracking = _habboTracking;
         _loc3_.openConnectionComposer = new _SafeCls_758(param1,param2);
         return createSession(_loc3_);
      }
      
      private function createSession(param1:RoomSession) : Boolean
      {
         if(!initialized)
         {
            _SafeCls_48.log("[RoomSessionManager] Not initialized, crating pending session for room: " + param1.roomId + ". Room Engine Initialized: " + _SafeStr_9356);
            _SafeStr_8566 = param1;
            return false;
         }
         var _loc2_:String = getRoomIdentifier(param1.roomId);
         _SafeStr_8045 = true;
         if(_SafeStr_6790.getValue(_loc2_) != null)
         {
            disposeSession(param1.roomId,false);
         }
         param1.connection = _communication ? _communication.connection : null;
         _SafeStr_6790.add(_loc2_,param1);
         events.dispatchEvent(new RoomSessionEvent("RSE_CREATED",param1));
         if(_SafeStr_8685)
         {
            _roomEngine.events.addEventListener("RCLE_SUCCESS",onRoomContentLoaded);
            _SafeStr_7814 = [];
            _SafeStr_9488 = param1;
            if(_SafeStr_7814.length == 0)
            {
               startSession(param1);
            }
         }
         return true;
      }
      
      private function onRoomContentLoaded(param1:Event) : void
      {
         if(_SafeStr_7814 == null || _SafeStr_7814.length == 0)
         {
            return;
         }
         var _loc2_:int = int(_SafeStr_7814.indexOf(param1["contentType"]));
         if(_loc2_ != -1)
         {
            _SafeStr_7814.splice(_loc2_,1);
         }
         if(_SafeStr_7814.length == 0)
         {
            startSession(_SafeStr_9488);
         }
      }
      
      public function startSession(param1:IRoomSession) : Boolean
      {
         if(param1.state == "RSE_STARTED")
         {
            return false;
         }
         if(param1.isGameSession)
         {
            return true;
         }
         if(param1.start())
         {
            _SafeStr_8045 = false;
            events.dispatchEvent(new RoomSessionEvent("RSE_STARTED",param1));
            updateHandlers(param1);
            return true;
         }
         disposeSession(param1.roomId);
         _SafeStr_8045 = false;
         return false;
      }
      
      public function startGameSession() : void
      {
         var _loc1_:RoomSession = new RoomSession();
         _loc1_.roomId = 1;
         _loc1_.habboTracking = _habboTracking;
         _loc1_.isGameSession = true;
         _loc1_.connection = _communication.connection;
         _SafeStr_6790.add(getRoomIdentifier(_loc1_.roomId),_loc1_);
         events.dispatchEvent(new RoomSessionEvent("RSE_CREATED",_loc1_));
      }
      
      public function disposeGameSession() : void
      {
         var _loc2_:String = getRoomIdentifier(1);
         var _loc1_:RoomSession = _SafeStr_6790.getValue(_loc2_);
         if(_loc1_ && _loc1_.isGameSession)
         {
            disposeSession(1,false);
         }
      }
      
      public function sessionUpdate(param1:int, param2:String) : void
      {
         var _loc3_:IRoomSession = getSession(param1);
         if(_loc3_ != null)
         {
            switch(param2)
            {
               case "RS_DISCONNECTED":
                  disposeSession(param1);
                  break;
               case "RS_CONNECTED":
               case "RS_READY":
            }
         }
      }
      
      public function sessionReinitialize(param1:int, param2:int) : void
      {
         var _loc5_:String = getRoomIdentifier(param1);
         var _loc3_:RoomSession = _SafeStr_6790.remove(_loc5_) as RoomSession;
         if(_loc3_ == null)
         {
            _loc3_ = new RoomSession();
            _loc3_.roomId = param1;
            _loc3_.skipOpc = true;
            _loc3_.habboTracking = _habboTracking;
            createSession(_loc3_);
         }
         _loc3_.reset(param2);
         _loc5_ = getRoomIdentifier(param2);
         var _loc4_:RoomSession = _SafeStr_6790.remove(_loc5_);
         if(_loc4_ != null)
         {
         }
         _SafeStr_6790.add(_loc5_,_loc3_);
         updateHandlers(_loc3_);
      }
      
      public function getSession(param1:int) : IRoomSession
      {
         var _loc2_:String = getRoomIdentifier(param1);
         return _SafeStr_6790.getValue(_loc2_) as IRoomSession;
      }
      
      public function disposeSession(param1:int, param2:Boolean = true) : void
      {
         var _loc4_:String = getRoomIdentifier(param1);
         var _loc3_:RoomSession = _SafeStr_6790.remove(_loc4_) as RoomSession;
         if(_loc3_ != null)
         {
            events.dispatchEvent(new RoomSessionEvent("RSE_ENDED",_loc3_,param2));
            _loc3_.dispose();
            _roomEngine.purgeRoomContent();
            if(!_avatarRenderer)
            {
            }
            System.pauseForGCIfCollectionImminent(0.26);
         }
      }
      
      private function updateHandlers(param1:IRoomSession) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BaseHandler = null;
         if(param1 != null && _handlers != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _handlers.length)
            {
               _loc2_ = _handlers[_loc3_] as BaseHandler;
               if(_loc2_ != null)
               {
                  _loc2_._SafeStr_6576 = param1.roomId;
               }
               _loc3_++;
            }
         }
      }
      
      private function getRoomIdentifier(param1:int) : String
      {
         return "hard_coded_room_id";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_758 = "_-l6"
 * @identifier _SafeCls_1165 = "_-yC"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_759 = "_-MX"
 * @identifier _SafeStr_6576 = "_-rQ"
 * @identifier _SafeStr_6790 = "_-B9"
 * @identifier _SafeStr_7814 = "_-L2"
 * @identifier _SafeStr_8045 = "_-N1Q"
 * @identifier _SafeStr_8566 = "_-S1o"
 * @identifier _SafeStr_8685 = "_-Kf"
 * @identifier _SafeStr_9356 = "_-W3"
 * @identifier _SafeStr_9488 = "_-D1j"
 * @identifier _SafeStr_9784 = "_-u1j"
 * @identifier _SafeStr_9834 = "_-fH"
 * @identifier _SafeStr_10320 = "_-68"
 * @identifier _SafeStr_10417 = "_-x1c"
 */
