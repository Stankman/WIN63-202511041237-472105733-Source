package com.sulake.habbo.game.snowwar
{
   import _SafePkg_233.*;
   import _SafePkg_395.*;
   import _SafePkg_291.*;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.*;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.game.HabboGameManager;
   import com.sulake.habbo.game.events.GameChatEvent;
   import com.sulake.habbo.game.snowwar.arena.ISynchronizedGameEvent;
   import com.sulake.habbo.game.snowwar.arena.SynchronizedGameArena;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.events.NewMoveTargetEvent;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.leaderboard.LeaderboardViewController;
   import com.sulake.habbo.game.snowwar.ui.GameArenaView;
   import com.sulake.habbo.game.snowwar.ui.GameEndingViewController;
   import com.sulake.habbo.game.snowwar.ui.GameLoadingViewController;
   import com.sulake.habbo.game.snowwar.ui.GameLobbyWindowCtrl;
   import com.sulake.habbo.game.snowwar.ui.GamesMainViewController;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import com.sulake.habbo.groups._SafeCls_4383;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.events.RoomObjectTileMouseEvent;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboGroupsManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboRoomUI;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.events.Event;
   
   public class SnowWarEngine extends _SafeCls_54 implements _SafeCls_75
   {
      
      private static const GHOST_CHECKSUM_TURNS_TO_CHECK:int = 3;
      
      public static const GET_SNOWWAR_TOKENS:String = "GET_SNOWWAR_TOKENS";
      
      public static const GET_SNOWWAR_TOKENS2:String = "GET_SNOWWAR_TOKENS2";
      
      public static const GET_SNOWWAR_TOKENS3:String = "GET_SNOWWAR_TOKENS3";
      
      public static const STATE_INACTIVE:int = 0;
      
      public static const STATE_GAME_STARTING:int = 1;
      
      public static const STATE_STAGE_LOADING:int = 2;
      
      public static const STATE_STAGE_STARTING:int = 3;
      
      public static const STATE_STAGE_RUNNING:int = 4;
      
      public static const STATE_STAGE_ENDING:int = 5;
      
      public static const STATE_GAME_OVER:int = 6;
      
      public static const STATE_REJOIN_GAME:int = 7;
      
      private static var _soundManager:_SafeCls_4770;
      
      private var _gameManager:HabboGameManager;
      
      private var _communication:_SafeCls_59;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_2343:_SafeCls_53;
      
      private var _localization:_SafeCls_52;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _avatarManager:_SafeCls_4301;
      
      private var _SafeStr_8197:_SafeCls_4383;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomUI:IRoomUI;
      
      private var _catalog:IHabboCatalog;
      
      private var _SafeStr_7793:_SafeCls_5969;
      
      private var _habboHelp:IHabboHelp;
      
      private var _friendList:_SafeCls_4501;
      
      private var _SafeStr_6616:SynchronizedGameArena;
      
      private var _SafeStr_6634:GameArenaView;
      
      private var _timeSinceLastUpdate:int;
      
      private var _SafeStr_6581:int = 0;
      
      private var _SafeStr_7234:_SafeCls_5964;
      
      private var _SafeStr_7979:int;
      
      private var _players:_SafeCls_58;
      
      private var _SafeStr_6899:int = 0;
      
      private var _SafeStr_7402:int = 0;
      
      private var _SafeStr_8583:int = 0;
      
      private var _serverChecksums:_SafeCls_58;
      
      private var _SafeStr_9041:Boolean = false;
      
      private var _SafeStr_7475:GameLoadingViewController;
      
      private var _SafeStr_6592:GameEndingViewController;
      
      private var _SafeStr_6930:GamesMainViewController;
      
      private var _SafeStr_7869:LeaderboardViewController;
      
      private var _SafeStr_7553:Boolean = false;
      
      private var _SafeStr_9769:Boolean = false;
      
      private var _SafeStr_9635:Boolean = false;
      
      private var _SafeStr_8737:Boolean = false;
      
      private var _stageLength:int;
      
      private var _SafeStr_6873:Boolean = false;
      
      private var _SafeStr_9692:Boolean = false;
      
      private var _SafeStr_2832:int = 0;
      
      private var _roomBeforeGame:int = -1;
      
      private var _SafeStr_3202:int = -1;
      
      private var _SafeStr_10045:Boolean = false;
      
      public function SnowWarEngine(param1:HabboGameManager, param2:_SafeCls_65, param3:uint = 0, param4:_SafeCls_55 = null)
      {
         super(param2,param3,param4);
         _gameManager = param1;
         queueInterface(new IIDHabboWindowManager(),onWindowManagerReady);
         queueInterface(new IIDHabboCommunicationManager(),onHabboCommunicationReady);
         queueInterface(new IIDHabboConfigurationManager(),onConfigurationReady);
         queueInterface(new IIDHabboLocalizationManager(),onLocalizationReady);
         queueInterface(new IIDHabboRoomSessionManager(),onRoomSessionManagerReady);
         queueInterface(new IIDSessionDataManager(),onSessionDataManagerReady);
         queueInterface(new IIDAvatarRenderManager(),onAvatarRenderedReady);
         queueInterface(new IIDRoomEngine(),onRoomEngineReady);
         queueInterface(new IIDHabboSoundManager(),onSoundManagerReady);
         queueInterface(new IIDHabboRoomUI(),onRoomUIReady);
         queueInterface(new IIDHabboCatalog(),onCatalogReady);
         queueInterface(new IIDHabboHelp(),onHabboHelpReady);
         queueInterface(new IIDHabboFriendList(),onFriendListReady);
         queueInterface(new IIDHabboGroupsManager(),onGroupsManagerReady);
         HabboGamesCom.log("SnowWarEngine initialized: " + param4);
         _SafeStr_6930 = new GamesMainViewController(this);
      }
      
      public static function playSound(param1:String, param2:int = 0) : void
      {
         if(_soundManager != null)
         {
            _soundManager.playSound(param1,param2);
         }
      }
      
      public static function stopSound(param1:String) : void
      {
         if(_soundManager != null)
         {
            _soundManager.stopSound(param1);
         }
      }
      
      public function get gameCenterEnabled() : Boolean
      {
         return _gameManager.gameCenterEnabled;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get config() : _SafeCls_53
      {
         return _SafeStr_2343;
      }
      
      public function get avatarManager() : _SafeCls_4301
      {
         return _avatarManager;
      }
      
      public function get groupsManager() : _SafeCls_4383
      {
         return _SafeStr_8197;
      }
      
      public function get roomUI() : IRoomUI
      {
         return _roomUI;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get friendList() : _SafeCls_4501
      {
         return _friendList;
      }
      
      public function get gameArena() : SynchronizedGameArena
      {
         return _SafeStr_6616;
      }
      
      public function get currentSubTurn() : int
      {
         return _SafeStr_6899;
      }
      
      public function get stageLength() : int
      {
         return _stageLength;
      }
      
      public function get roomBeforeGame() : int
      {
         return _roomBeforeGame;
      }
      
      public function get isGhostEnabled() : Boolean
      {
         return _SafeStr_7553;
      }
      
      public function get isGhostVisualizationEnabled() : Boolean
      {
         return _SafeStr_9769;
      }
      
      public function getArenaName(param1:GameLobbyData) : String
      {
         var _loc2_:String = "snowwar.field.name." + param1.fieldType;
         return localization.getLocalization(_loc2_,_loc2_);
      }
      
      override public function dispose() : void
      {
         if(_communication)
         {
            _communication.release(new IIDHabboCommunicationManager());
            _communication = null;
         }
         if(_windowManager)
         {
            _windowManager.release(new IIDHabboWindowManager());
            _windowManager = null;
         }
         if(_SafeStr_2343)
         {
            _SafeStr_2343.release(new IIDHabboConfigurationManager());
            _SafeStr_2343 = null;
         }
         if(_localization)
         {
            _localization.release(new IIDHabboLocalizationManager());
            _localization = null;
         }
         if(_roomSessionManager)
         {
            _roomSessionManager.release(new IIDHabboRoomSessionManager());
            _roomSessionManager = null;
         }
         if(_sessionDataManager != null)
         {
            _sessionDataManager.release(new IIDSessionDataManager());
            _sessionDataManager = null;
         }
         if(_roomEngine != null)
         {
            _roomEngine.events.removeEventListener("REE_OBJECTS_INITIALIZED",onRoomObjectsInitialized);
            _roomEngine.release(new IIDRoomEngine());
            _roomEngine = null;
         }
         if(_soundManager != null)
         {
            _soundManager.release(new IIDHabboSoundManager());
            _soundManager = null;
         }
         if(_habboHelp != null)
         {
            _habboHelp.release(new IIDHabboHelp());
            _habboHelp = null;
         }
         if(_avatarManager != null)
         {
            _avatarManager.release(new IIDAvatarRenderManager());
            _avatarManager = null;
         }
         if(_SafeStr_8197 != null)
         {
            _SafeStr_8197.release(new IIDHabboGroupsManager());
            _SafeStr_8197 = null;
         }
         if(_roomUI != null)
         {
            _roomUI.release(new IIDHabboRoomUI());
            _roomUI = null;
         }
         if(_catalog != null)
         {
            _catalog.release(new IIDHabboCatalog());
            _catalog = null;
         }
         if(_friendList != null)
         {
            _friendList.release(new IIDHabboFriendList());
            _friendList = null;
         }
         if(_SafeStr_7234 != null)
         {
            _SafeStr_7234.dispose();
            _SafeStr_7234 = null;
         }
         if(_SafeStr_6592)
         {
            _SafeStr_6592.dispose();
            _SafeStr_6592 = null;
         }
         disposeLoadingView();
         if(_SafeStr_6616 != null)
         {
            _SafeStr_6616.dispose();
            _SafeStr_6616 = null;
         }
         if(_SafeStr_6634 != null)
         {
            _SafeStr_6634.dispose();
            _SafeStr_6634 = null;
         }
         if(_SafeStr_6930)
         {
            _SafeStr_6930.dispose();
            _SafeStr_6930 = null;
         }
         if(_SafeStr_7793)
         {
            _SafeStr_7793.dispose();
            _SafeStr_7793 = null;
         }
         if(_SafeStr_7869)
         {
            _SafeStr_7869.dispose();
            _SafeStr_7869 = null;
         }
         super.dispose();
      }
      
      private function onWindowManagerReady(param1:IID, param2:IUnknown) : void
      {
         _windowManager = param2 as _SafeCls_4295;
         WindowUtils.init(assets,_windowManager);
      }
      
      private function onHabboCommunicationReady(param1:IID, param2:IUnknown) : void
      {
         _communication = param2 as _SafeCls_59;
         _SafeStr_7793 = new _SafeCls_5969(this);
      }
      
      private function onConfigurationReady(param1:IID, param2:IUnknown) : void
      {
         _SafeStr_2343 = param2 as _SafeCls_53;
         _SafeStr_7553 = _SafeStr_2343.getBoolean("snowwar.ghost.enabled");
         if(_SafeStr_7553)
         {
            _SafeStr_9769 = _SafeStr_2343.getBoolean("snowwar.ghost.visualization.enabled");
            _SafeStr_9635 = _SafeStr_2343.getBoolean("snowwar.ghost.immediate.enabled");
         }
         HabboGamesCom.logEnabled = _SafeStr_2343.getBoolean("snowwar.log.enabled");
      }
      
      private function onLocalizationReady(param1:IID, param2:IUnknown) : void
      {
         _localization = param2 as _SafeCls_52;
      }
      
      private function onSessionDataManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _sessionDataManager = param2 as ISessionDataManager;
      }
      
      private function onRoomSessionManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _roomSessionManager = param2 as IRoomSessionManager;
      }
      
      private function onAvatarRenderedReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _avatarManager = param2 as _SafeCls_4301;
         _avatarManager.events.addEventListener("AVATAR_RENDER_READY",onAvatarReady);
      }
      
      private function onGroupsManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_8197 = param2 as _SafeCls_4383;
      }
      
      private function onAvatarReady(param1:Event) : void
      {
         var _loc3_:XmlAsset = null;
         var _loc2_:Boolean = (context.assets as AssetLibraryCollection).hasAssetLibrary(assets.name);
         if(!_loc2_)
         {
            HabboGamesCom.log(assets.manifest);
            (context.assets as AssetLibraryCollection).addAssetLibrary(assets);
            _loc3_ = assets.getAssetByName("figure") as XmlAsset;
            _avatarManager.injectFigureData(_loc3_.content as XML);
            _avatarManager.resetAssetManager();
         }
      }
      
      private function onRoomEngineReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _roomEngine = param2 as IRoomEngine;
         _roomEngine.events.addEventListener("REE_OBJECTS_INITIALIZED",onRoomObjectsInitialized);
      }
      
      private function onRoomObjectsInitialized(param1:RoomEngineEvent) : void
      {
         if(_SafeStr_6616)
         {
            send(new Game2LoadStageReadyMessageComposer(100));
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         if(_communication)
         {
            _communication.connection.send(param1);
         }
      }
      
      private function onSoundManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _soundManager = _SafeCls_4770(param2);
      }
      
      private function onRoomUIReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _roomUI = param2 as IRoomUI;
      }
      
      private function onCatalogReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _catalog = param2 as IHabboCatalog;
      }
      
      public function showGamesMainView() : void
      {
         _SafeStr_6930.toggleVisibility();
      }
      
      private function onHabboHelpReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _habboHelp = param2 as IHabboHelp;
      }
      
      private function onFriendListReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _friendList = param2 as _SafeCls_4501;
      }
      
      public function onGameDirectoryAvailable(param1:Boolean) : void
      {
         if(param1)
         {
            showGamesMainView();
         }
      }
      
      public function initArena(param1:int, param2:int, param3:int, param4:Array) : void
      {
         if(!_SafeStr_6616)
         {
            _SafeStr_6616 = new SynchronizedGameArena();
            _SafeStr_6616.setExtension(new _SafeCls_6245());
            _SafeStr_6616.initialize(this,param3);
            _SafeStr_6634 = new GameArenaView(this);
            _roomSessionManager.disposeSession(-1,false);
            _roomSessionManager.startGameSession();
            registerUpdateReceiver(this,1);
            _timeSinceLastUpdate = 0;
            _SafeStr_6899 = 0;
            _SafeStr_7402 = 0;
         }
      }
      
      public function startServerGame(param1:String) : void
      {
         initGameDirectoryConnection();
         send(new _SafeCls_502(param1));
      }
      
      public function initGameDirectoryConnection() : void
      {
         send(new Game2CheckGameDirectoryStatusMessageComposer());
      }
      
      public function startQuickServerGame() : void
      {
         send(new _SafeCls_638());
      }
      
      private function getCurrentStage() : _SafeCls_6195
      {
         if(!_SafeStr_6616)
         {
            return null;
         }
         return _SafeStr_6616.getCurrentStage() as _SafeCls_6195;
      }
      
      public function getCurrentPlayer() : HumanGameObject
      {
         return getPlayer(_SafeStr_7979);
      }
      
      public function getPlayer(param1:int) : HumanGameObject
      {
         var _loc2_:_SafeCls_6194 = getCurrentStage();
         if(!_loc2_)
         {
            return null;
         }
         return _loc2_.getGameObject(param1) as HumanGameObject;
      }
      
      public function handleClickOnTile(param1:RoomObjectTileMouseEvent) : void
      {
         if(_SafeStr_6581 != 4)
         {
            return;
         }
         var _loc2_:int = _SafeCls_6233.getClickTypeOnTile(param1.altKey,param1.shiftKey);
         if(_loc2_ == 0)
         {
            moveOwnAvatarTo(param1.tileXAsInt,param1.tileYAsInt);
         }
         else
         {
            throwSnowballAt(param1.tileXAsInt,param1.tileYAsInt,getTrajectoryFromClickType(_loc2_));
         }
      }
      
      public function handleClickOnHuman(param1:int, param2:Boolean, param3:Boolean) : void
      {
         var _loc7_:HumanGameObject = null;
         var _loc4_:HumanGameObject = null;
         var _loc6_:int = 0;
         if(_SafeStr_6581 != 4)
         {
            return;
         }
         var _loc5_:HumanGameObject = getGhostPlayer();
         if(param1 == _SafeStr_7979 || _SafeStr_7553 && _loc5_ && param1 == _loc5_.gameObjectId)
         {
            if(makeSnowball() && _SafeStr_6634)
            {
               _SafeStr_6634.startWaitingForSnowball();
            }
         }
         else
         {
            _loc7_ = getCurrentPlayer();
            _loc4_ = getPlayer(param1);
            if(_loc7_ && _loc4_ && _loc7_.team != _loc4_.team)
            {
               _loc6_ = _SafeCls_6233.getClickTypeOnOpponent(param2,param3);
               throwSnowballAtHuman(param1,getTrajectoryFromClickType(_loc6_));
            }
         }
      }
      
      public function handleMouseOverOnHuman(param1:int, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:HumanGameObject = getPlayer(param1);
         if(!_loc6_)
         {
            return;
         }
         if(_SafeStr_2343.getBoolean("snowstorm.settings.show_user_names"))
         {
            _loc4_ = _loc6_.team == 1 ? 4281310921 : 4290988872;
            _loc5_ = 500;
            _roomUI.showGamePlayerName(_loc6_.gameObjectId,_loc6_.name,_loc4_,_loc5_);
         }
         if(_SafeStr_6581 == 4)
         {
            _SafeStr_6634.updateTileCursor(_loc6_.team);
         }
      }
      
      public function moveOwnAvatarTo(param1:int, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_6195 = null;
         if(_SafeStr_6581 != 4)
         {
            return;
         }
         var _loc4_:HumanGameObject = getCurrentPlayer();
         if(_loc4_)
         {
            _loc6_ = param1 * 3200;
            _loc5_ = param2 * 3200;
            _loc3_ = getCurrentStage();
            if(_loc3_)
            {
               send(new Game2SetUserMoveTargetMessageComposer(_loc6_,_loc5_,_SafeStr_6616.getTurnNumber(),_SafeStr_6616.subturn));
               walkGhost(_loc4_,_loc6_,_loc5_);
            }
         }
      }
      
      public function getGhostPlayer() : HumanGameObject
      {
         var _loc1_:HumanGameObject = getCurrentPlayer();
         if(_loc1_)
         {
            return getPlayer(_loc1_.ghostObjectId);
         }
         return null;
      }
      
      private function throwSnowballAtHuman(param1:int, param2:int) : void
      {
         var _loc3_:HumanGameObject = getCurrentPlayer();
         if(_loc3_ && _loc3_.canThrowSnowballs())
         {
            send(new Game2ThrowSnowballAtHumanMessageComposer(param1,param2,_SafeStr_6616.getTurnNumber(),_SafeStr_6616.subturn));
            stopGhost();
         }
      }
      
      private function throwSnowballAt(param1:int, param2:int, param3:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:HumanGameObject = getCurrentPlayer();
         if(_loc4_ && _loc4_.canThrowSnowballs())
         {
            _loc6_ = param1 * 3200;
            _loc5_ = param2 * 3200;
            send(new Game2ThrowSnowballAtPositionMessageComposer(_loc6_,_loc5_,param3,_SafeStr_6616.getTurnNumber(),_SafeStr_6616.subturn));
            stopGhost();
         }
      }
      
      private function getTrajectoryFromClickType(param1:int) : int
      {
         var _loc2_:int = 0;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = 0;
               break;
            case 1:
               _loc2_ = 2;
               break;
            case 2:
               _loc2_ = 1;
               break;
            default:
               _loc2_ = 3;
         }
         return _loc2_;
      }
      
      public function makeSnowball() : Boolean
      {
         if(_SafeStr_6581 != 4)
         {
            return false;
         }
         var _loc1_:HumanGameObject = getCurrentPlayer();
         if(_loc1_ && _loc1_.canMakeSnowballs())
         {
            send(new Game2MakeSnowballMessageComposer(_SafeStr_6616.getTurnNumber(),_SafeStr_6616.subturn));
            stopGhost();
            return true;
         }
         return false;
      }
      
      private function walkGhost(param1:HumanGameObject, param2:int, param3:int) : void
      {
         var _loc6_:Boolean = false;
         var _loc4_:HumanGameObject = null;
         var _loc5_:ISynchronizedGameEvent = null;
         if(_SafeStr_7553)
         {
            _loc6_ = param1 && param1.posture != "swdieback" && param1.posture != "swdiefront";
            _loc4_ = getGhostPlayer();
            if(_loc4_ && _loc6_)
            {
               _loc5_ = new NewMoveTargetEvent(_loc4_,param2,param3);
               if(_SafeStr_9635)
               {
                  _loc5_.apply(gameArena.getCurrentStage());
               }
               else
               {
                  gameArena.addGameEvent(gameArena.getTurnNumber(),gameArena.subturn,_loc5_);
               }
            }
         }
      }
      
      private function stopGhost() : void
      {
         var _loc1_:HumanGameObject = null;
         if(_SafeStr_7553)
         {
            _loc1_ = getGhostPlayer();
            if(_loc1_)
            {
               _loc1_.stopMovement();
            }
         }
      }
      
      public function update(param1:uint) : void
      {
         if(!_SafeStr_6616 || !_SafeStr_6581 == 4 || !_SafeStr_6581 == 3)
         {
            return;
         }
         if(_SafeStr_6634 && _SafeStr_6581 == 3)
         {
            _SafeStr_6634.update(param1,_SafeStr_6616.subturn == 0);
         }
         _timeSinceLastUpdate += param1;
         var _loc8_:int = (_SafeStr_6616.getExtension() as _SafeCls_6245).getPulseInterval();
         if(!_SafeStr_9041 && _timeSinceLastUpdate > _loc8_ && _SafeStr_6899 < _SafeStr_7402)
         {
            _SafeStr_6616.pulse();
            _timeSinceLastUpdate -= _loc8_;
            _SafeStr_6899 = _SafeStr_6899 + 1;
            if(_timeSinceLastUpdate > _loc8_)
            {
               _timeSinceLastUpdate = 0;
            }
            var _loc9_:int = _SafeStr_7402 - currentSubTurn;
            while(0 > ((_loc9_--,3)))
            {
               _SafeStr_6616.pulse();
               _SafeStr_6899 = _SafeStr_6899 + 1;
            }
            if(_SafeStr_6634 && _SafeStr_6581 == 4)
            {
               _SafeStr_6634.update(param1,_SafeStr_6616.subturn == 0);
            }
            if(_SafeStr_6899 % _SafeStr_6616.getNumberOfSubTurns() == 0)
            {
               var _loc5_:int = gameArena.getTurnNumber() - 1;
               var _loc6_:int = gameArena.getCheckSum(0);
               var _loc7_:int = int(_serverChecksums[0]);
               checkGhostLocation(0);
               var _loc3_:* = 0 < _SafeStr_8583 - 3;
               var _loc10_:* = 0 != 0;
               if(_SafeStr_8737)
               {
                  HabboGamesCom.log("Turn: " + [0,_SafeStr_8583] + " currentSubTurn:" + _SafeStr_6899 + " maxSubTurn:" + _SafeStr_7402 + " serverChecksum:" + 0 + " clientChecksum:" + 0);
                  var _loc2_:int = -1;
                  var _loc4_:uint = 255;
                  HabboGamesCom.log("ERROR WAS GENERATED! Requesting full status!");
                  _SafeStr_6634.showChecksumError(0);
                  requestFullStatus(0);
                  _SafeStr_8737 = false;
                  _SafeStr_9041 = true;
               }
            }
         }
      }
      
      private function checkGhostLocation(param1:int) : void
      {
         var _loc3_:HumanGameObject = null;
         var _loc6_:Location3D = null;
         var _loc2_:HumanGameObject = null;
         var _loc5_:Boolean = false;
         var _loc4_:int = 0;
         if(_SafeStr_7553)
         {
            _loc3_ = getCurrentPlayer();
            _loc6_ = _loc3_.currentLocation;
            _loc2_ = getGhostPlayer();
            _loc5_ = false;
            _loc4_ = -3;
            while(_loc4_ < 3)
            {
               _loc5_ = _loc2_.isInGhostDistance(param1 + _loc4_,_loc6_);
               if(_loc5_)
               {
                  break;
               }
               _loc4_++;
            }
            _loc2_.removeGhostLocation(param1 - 3);
            if(!_loc5_ && param1 > 3)
            {
               HabboGamesCom.log("GHOST CHECKSUM MISMATCH, checksumTurn:" + param1 + " currentLocation:" + _loc6_);
               _loc2_.reinitGhost(_loc3_);
               _loc2_.addGhostLocation(param1);
               _SafeStr_6634.showChecksumError(65280);
            }
         }
      }
      
      public function nextTurn(param1:int, param2:int, param3:Boolean = false) : void
      {
         _SafeStr_8583 = param1;
         _serverChecksums[_SafeStr_8583] = param2;
         _SafeStr_7402 = (param1 + 1) * gameArena.getNumberOfSubTurns();
         if(param3)
         {
            _SafeStr_6899 = _SafeStr_7402 - gameArena.getNumberOfSubTurns();
            _timeSinceLastUpdate = (gameArena.getExtension() as _SafeCls_6245).getPulseInterval();
            _SafeStr_9041 = false;
            if(_SafeStr_7553)
            {
               getGhostPlayer().addGhostLocation(_SafeStr_8583);
            }
         }
      }
      
      public function requestFullStatus(param1:int) : void
      {
         send(new Game2RequestFullStatusUpdateMessageComposer(param1));
      }
      
      public function alert(param1:String) : void
      {
         removeOldAlert();
         if(!_SafeStr_7234)
         {
            _SafeStr_7234 = _windowManager.alert("SnowWar Alert",param1,0,onAlertClose);
         }
         else
         {
            _SafeStr_7234.summary = param1;
         }
         HabboGamesCom.log("[HabboGameManager.alert] " + param1);
      }
      
      public function disposeLoadingView() : void
      {
         if(_SafeStr_7475)
         {
            _SafeStr_7475.dispose();
            _SafeStr_7475 = null;
         }
      }
      
      public function removeOldAlert() : void
      {
         if(_SafeStr_7234)
         {
            _SafeStr_7234.dispose();
            _SafeStr_7234 = null;
         }
      }
      
      public function generateChecksumMismatch() : void
      {
         if(_SafeStr_6581 != 4)
         {
            return;
         }
         _SafeStr_8737 = true;
      }
      
      private function onAlertClose(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         removeOldAlert();
      }
      
      public function set ownId(param1:int) : void
      {
         _SafeStr_7979 = param1;
      }
      
      public function get ownId() : int
      {
         return _SafeStr_7979;
      }
      
      public function initView() : void
      {
         if(_SafeStr_6634)
         {
            _SafeStr_6634.init();
         }
      }
      
      public function get mainView() : GamesMainViewController
      {
         return _SafeStr_6930;
      }
      
      public function get lobbyView() : GameLobbyWindowCtrl
      {
         if(_SafeStr_6930)
         {
            return _SafeStr_6930.lobbyView;
         }
         return null;
      }
      
      public function stageLoading(param1:int, param2:Array) : void
      {
         if(_SafeStr_7475 != null)
         {
            _SafeStr_6581 = 2;
            _SafeStr_7475.showReadyPlayers(param2);
         }
      }
      
      public function startStage(param1:int) : void
      {
         if(_SafeStr_6634)
         {
            _roomUI.visible = true;
            disposeLoadingView();
            playSound("HBSTG_ig_countdown");
            _SafeStr_6634.initGameUI(param1);
            _SafeStr_6581 = 3;
         }
      }
      
      public function stageRunning(param1:int) : void
      {
         if(param1 > 0)
         {
            _stageLength = param1;
            _SafeStr_6581 = 4;
         }
         else
         {
            _SafeStr_6581 = 5;
         }
         _SafeStr_6899 = 0;
         _SafeStr_7402 = 0;
      }
      
      public function resetGameSession() : void
      {
         _roomEngine.isGameMode = false;
         _SafeStr_6581 = 5;
         removeUpdateReceiver(this);
         if(_SafeStr_6616)
         {
            _SafeStr_6616.dispose();
            _SafeStr_6616 = null;
         }
         stopSound("HBSTG_snowwar_walk");
         send(new Game2GetAccountGameStatusMessageComposer(0));
      }
      
      public function resetRoomSession() : void
      {
         _roomSessionManager.disposeGameSession();
         if(_SafeStr_6634)
         {
            _SafeStr_6634.dispose();
            _SafeStr_6634 = null;
         }
      }
      
      public function gameOver(param1:int, param2:Array, param3:Game2SnowWarGameStats, param4:Game2GameResult) : void
      {
         _SafeStr_6581 = 6;
         _SafeStr_6930.close(false);
         if(_SafeStr_6592)
         {
            _SafeStr_6592.dispose();
            _SafeStr_6592 = null;
         }
         if(_SafeStr_6634)
         {
            _SafeStr_6634.removeGameUI();
         }
         _SafeStr_6592 = new GameEndingViewController(this,param2,param3,param4,param1);
      }
      
      public function gameStarted(param1:GameLobbyData) : void
      {
         _SafeStr_6581 = 1;
         _SafeStr_6873 = false;
         _players = new _SafeCls_58();
         _serverChecksums = new _SafeCls_58();
         for each(var _loc2_ in param1.players)
         {
            _players.add(_loc2_.userId,_loc2_);
         }
         if(_SafeStr_6592)
         {
            _SafeStr_6592.dispose();
            _SafeStr_6592 = null;
         }
         if(!_SafeStr_7475)
         {
            _SafeStr_7475 = new GameLoadingViewController(this);
         }
         _SafeStr_7475.show(param1);
      }
      
      public function rejoinGame(param1:int) : void
      {
         _SafeStr_6581 = _SafeStr_6873 ? 7 : 6;
         _roomBeforeGame = param1;
         if(_SafeStr_6592)
         {
            _SafeStr_6592.changeToWaitState(_SafeStr_6873);
            _SafeStr_6873 = false;
         }
      }
      
      public function playerRematches(param1:int) : void
      {
         if(_SafeStr_6592)
         {
            _SafeStr_6592.playerRematches(param1);
         }
      }
      
      public function startLobbyCounter(param1:int) : void
      {
         if(_SafeStr_6581 == 7 && _SafeStr_6592 != null)
         {
            _SafeStr_6592.startLobbyCountDown(param1);
         }
         else if(lobbyView)
         {
            lobbyView.startCountdown(param1);
         }
      }
      
      public function sendRejoinGame() : void
      {
         _SafeStr_6873 = true;
         send(new Game2PlayAgainMessageComposer());
      }
      
      public function addChatMessage(param1:int, param2:String, param3:Boolean = false) : void
      {
         if(_players == null)
         {
            return;
         }
         var _loc6_:GameLobbyPlayerData = _players.getValue(param1);
         if(_loc6_ == null)
         {
            return;
         }
         var _loc5_:int = _loc6_.teamId == 1 ? -300 : 300;
         var _loc4_:uint = _loc6_.teamId == 1 ? 255 : 16711680;
         _gameManager.events.dispatchEvent(new GameChatEvent("gce_game_chat",param1,param2,_loc5_,_loc4_,_loc6_.figure,_loc6_.gender,_loc6_.name,_loc6_.teamId,param3));
      }
      
      public function stopLobbyCounter() : void
      {
         if(_SafeStr_6581 == 7 && _SafeStr_6592 != null)
         {
            _SafeStr_6873 = true;
            _SafeStr_6592.changeToWaitState(_SafeStr_6873);
         }
         else if(lobbyView)
         {
            lobbyView.stopCountdown();
         }
      }
      
      public function createLobby(param1:GameLobbyData) : void
      {
         var _loc2_:* = null;
         if(_SafeStr_6581 == 6)
         {
            _SafeStr_6873 = true;
         }
         if(_SafeStr_6592 != null && _SafeStr_6581 != 7)
         {
            _SafeStr_6592.changeToWaitState(_SafeStr_6873);
            _SafeStr_6581 = 7;
            _SafeStr_6873 = false;
         }
         if(_SafeStr_6581 == 7 && _SafeStr_6592 != null)
         {
            _SafeStr_6592.changeToLobbyState(param1);
            for each(_loc2_ in param1.players)
            {
               _SafeStr_6592.playerJoined(_loc2_);
            }
         }
         else
         {
            _SafeStr_6581 = 0;
            mainView.openGameLobbyWindow(getArenaName(param1),param1.numberOfTeams,param1.maximumPlayers);
            for each(_loc2_ in param1.players)
            {
               lobbyView.playerJoined(_loc2_);
            }
         }
      }
      
      public function userJoined(param1:GameLobbyPlayerData) : void
      {
         if(_SafeStr_6581 == 7 && _SafeStr_6592 != null)
         {
            _SafeStr_6592.playerJoined(param1);
         }
         else
         {
            _SafeStr_6581 = 0;
            if(lobbyView)
            {
               lobbyView.playerJoined(param1);
            }
         }
      }
      
      public function userLeft(param1:int) : void
      {
         if(_SafeStr_6581 == 7 && _SafeStr_6592 != null)
         {
            _SafeStr_6592.playerLeft(param1);
         }
         else
         {
            _SafeStr_6581 = 0;
            if(lobbyView)
            {
               lobbyView.playerLeft(param1);
            }
         }
      }
      
      public function gamesLeft(param1:int, param2:Boolean, param3:int) : void
      {
         if(param1 == 0)
         {
            _SafeStr_9692 = param2;
            _SafeStr_2832 = param3;
            if(_SafeStr_6592)
            {
               _SafeStr_6592.updateGamesLeft();
            }
            if(_SafeStr_6930)
            {
               _SafeStr_6930.updateGameStartingStatus();
            }
         }
      }
      
      public function get isGameStarting() : Boolean
      {
         return _SafeStr_6581 == 1 || _SafeStr_6581 == 7;
      }
      
      public function resetSession() : void
      {
         resetGameSession();
         resetRoomSession();
         if(_SafeStr_6592)
         {
            _SafeStr_6592.dispose();
            _SafeStr_6592 = null;
         }
         if(_SafeStr_6930)
         {
            _SafeStr_6930.openMainWindow(false);
         }
      }
      
      public function gameCancelled(param1:Boolean) : void
      {
         resetSession();
         if(param1)
         {
            _gameManager.onSnowWarArenaSessionEnded();
         }
      }
      
      public function get hasUnlimitedGames() : Boolean
      {
         return _SafeStr_9692;
      }
      
      public function get freeGamesLeft() : int
      {
         return _SafeStr_2832;
      }
      
      public function stopWaitingForSnowball(param1:int) : void
      {
         if(_SafeStr_6634 != null && param1 == _SafeStr_7979)
         {
            _SafeStr_6634.stopWaitingForSnowball();
         }
      }
      
      public function openGetMoreGames(param1:String) : void
      {
         _catalog.buySnowWarTokensOffer("GET_SNOWWAR_TOKENS");
         logGameEvent(param1);
      }
      
      public function openClubCenter(param1:String) : void
      {
         _catalog.openClubCenter();
         logGameEvent(param1);
      }
      
      public function logGameEvent(param1:String) : void
      {
         send(new _SafeCls_1158("GameFramework","SnowStorm",param1,"",freeGamesLeft));
      }
      
      public function registerHit(param1:HumanGameObject, param2:HumanGameObject) : void
      {
         if(_SafeStr_7979 == param1.gameObjectId)
         {
            _SafeStr_6634.flashOwnScore(false);
         }
         else if(_SafeStr_7979 == param2.gameObjectId)
         {
            _SafeStr_6634.flashOwnScore(true);
         }
      }
      
      public function set gamesPlayed(param1:int) : void
      {
         _SafeStr_3202 = param1;
      }
      
      public function promoteGame() : void
      {
         if(_SafeStr_10045 || _SafeStr_3202 != 0)
         {
            return;
         }
         _SafeStr_10045 = true;
         var _loc2_:* = _SafeStr_2343.getInteger("new.identity",0) > 0;
         var _loc1_:String = _SafeStr_2343.getProperty("new.user.wing");
         if(_loc2_ && _loc1_ != "game")
         {
            return;
         }
         _habboHelp.showWelcomeScreen("HTIE_ICON_GAMES","snowwar.promotion",0,"GAMES");
      }
      
      public function showLeaderboard() : void
      {
         leaderboard.selectedGame = 0;
         leaderboard.showFriendsAllTime();
      }
      
      public function get leaderboard() : LeaderboardViewController
      {
         if(!_SafeStr_7869 && !gameCenterEnabled)
         {
            _SafeStr_7869 = new LeaderboardViewController(this);
         }
         return _SafeStr_7869;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_502 = "_-b1E"
 * @identifier _SafeCls_638 = "_-b1B"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4383 = "_-929"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafeCls_6233 = "_-J0"
 * @identifier _SafeCls_6245 = "_-Y11"
 * @identifier _SafePkg_233 = "_-F18"
 * @identifier _SafePkg_291 = "_-nj"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_395 = "_-iT"
 * @identifier _SafeStr_2343 = "_-Z18"
 * @identifier _SafeStr_2832 = "_-Z1k"
 * @identifier _SafeStr_3202 = "_-j1z"
 * @identifier _SafeStr_6581 = "_-52Q"
 * @identifier _SafeStr_6592 = "_-110"
 * @identifier _SafeStr_6616 = "_-qL"
 * @identifier _SafeStr_6634 = "_-M20"
 * @identifier _SafeStr_6873 = "_-73"
 * @identifier _SafeStr_6899 = "_-H1U"
 * @identifier _SafeStr_6930 = "_-P6"
 * @identifier _SafeStr_7234 = "_-yD"
 * @identifier _SafeStr_7402 = "_-js"
 * @identifier _SafeStr_7475 = "_-O1i"
 * @identifier _SafeStr_7553 = "_-Y1P"
 * @identifier _SafeStr_7793 = "_-N2Q"
 * @identifier _SafeStr_7869 = "_-O2p"
 * @identifier _SafeStr_7979 = "_-A1J"
 * @identifier _SafeStr_8197 = "_-y1a"
 * @identifier _SafeStr_8583 = "_-j1S"
 * @identifier _SafeStr_8737 = "_-t4"
 * @identifier _SafeStr_9041 = "_-o1K"
 * @identifier _SafeStr_9635 = "_-Y1S"
 * @identifier _SafeStr_9692 = "_-5f"
 * @identifier _SafeStr_9769 = "_-nC"
 * @identifier _SafeStr_10045 = "_-N1Z"
 */
