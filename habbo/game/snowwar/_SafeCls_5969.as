package com.sulake.habbo.game.snowwar
{
   import _SafePkg_162._SafeCls_1269;
   import _SafePkg_2096.CreateSnowballEventData;
   import _SafePkg_2096.HumanGetsSnowballsFromMachineEventData;
   import _SafePkg_2096.HumanLeftGameEventData;
   import _SafePkg_2096.HumanStartsToMakeASnowballEventData;
   import _SafePkg_2096.HumanThrowsSnowballAtHumanEventData;
   import _SafePkg_2096.HumanThrowsSnowballAtPositionEventData;
   import _SafePkg_2096.MachineCreatesSnowballEventData;
   import _SafePkg_2096.NewMoveTargetEventData;
   import _SafePkg_2096.SnowWarGameEventData;
   import _SafePkg_2106.HumanGameObjectData;
   import _SafePkg_2106.SnowWarGameObjectData;
   import _SafePkg_2106.SnowballGameObjectData;
   import _SafePkg_2106.SnowballMachineGameObjectData;
   import _SafePkg_2106.SnowballPileGameObjectData;
   import _SafePkg_2106.TreeGameObjectData;
   import _SafePkg_233.Game2GetAccountGameStatusMessageComposer;
   import _SafePkg_305.Game2FriendsLeaderboardEvent;
   import _SafePkg_305.Game2TotalGroupLeaderboardEvent;
   import _SafePkg_305.Game2TotalLeaderboardEvent;
   import _SafePkg_305.Game2WeeklyFriendsLeaderboardEvent;
   import _SafePkg_305.Game2WeeklyGroupLeaderboardEvent;
   import _SafePkg_305.Game2WeeklyLeaderboardEvent;
   import _SafePkg_424.Game2AccountGameStatusMessageEvent;
   import _SafePkg_424.Game2GameCancelledMessageEvent;
   import _SafePkg_424.Game2GameDirectoryStatusMessageEvent;
   import _SafePkg_424.Game2InArenaQueueMessageEvent;
   import _SafePkg_424.Game2JoiningGameFailedMessageEvent;
   import _SafePkg_424.Game2StartCounterMessageEvent;
   import _SafePkg_424.Game2StartingGameFailedMessageEvent;
   import _SafePkg_424.Game2StopCounterMessageEvent;
   import _SafePkg_424.Game2UserBlockedMessageEvent;
   import _SafePkg_424.Game2UserLeftGameMessageEvent;
   import _SafePkg_424._SafeCls_575;
   import _SafePkg_424._SafeCls_1088;
   import _SafePkg_424._SafeCls_568;
   import _SafePkg_424._SafeCls_888;
   import _SafePkg_1460.Game2GroupLeaderboardParser;
   import _SafePkg_1460.Game2LeaderboardParser;
   import _SafePkg_1460.Game2WeeklyGroupLeaderboardParser;
   import _SafePkg_1460.Game2WeeklyLeaderboardParser;
   import _SafePkg_485._SafeCls_1282;
   import _SafePkg_485._SafeCls_484;
   import _SafePkg_316._SafeCls_802;
   import _SafePkg_316._SafeCls_315;
   import _SafePkg_316._SafeCls_351;
   import _SafePkg_316._SafeCls_1267;
   import _SafePkg_316._SafeCls_1161;
   import _SafePkg_316._SafeCls_441;
   import _SafePkg_316._SafeCls_856;
   import _SafePkg_316._SafeCls_932;
   import _SafePkg_316._SafeCls_551;
   import _SafePkg_316._SafeCls_1101;
   import _SafePkg_316._SafeCls_382;
   import _SafePkg_316._SafeCls_366;
   import _SafePkg_316._SafeCls_443;
   import _SafePkg_1340._SafeCls_1942;
   import _SafePkg_1340._SafeCls_1700;
   import _SafePkg_1340._SafeCls_1789;
   import _SafePkg_1340._SafeCls_1807;
   import _SafePkg_1340._SafeCls_1339;
   import _SafePkg_1340._SafeCls_1706;
   import _SafePkg_1340._SafeCls_1848;
   import _SafePkg_1340._SafeCls_1613;
   import _SafePkg_1340._SafeCls_1888;
   import _SafePkg_1340._SafeCls_1677;
   import _SafePkg_1340._SafeCls_1519;
   import _SafePkg_1340._SafeCls_1925;
   import _SafePkg_1340._SafeCls_1522;
   import _SafePkg_1844._SafeCls_1843;
   import _SafePkg_1844._SafeCls_1869;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_1377.Game2AccountGameStatusMessageParser;
   import _SafePkg_1377.Game2GameDirectoryStatusMessageParser;
   import _SafePkg_1377.Game2InArenaQueueMessageParser;
   import _SafePkg_1377.Game2JoiningGameFailedMessageParser;
   import _SafePkg_1377.Game2StartCounterMessageParser;
   import _SafePkg_1377.Game2UserBlockedMessageParser;
   import _SafePkg_1377.Game2UserLeftGameMessageParser;
   import _SafePkg_1377._SafeCls_1452;
   import _SafePkg_1377._SafeCls_1905;
   import _SafePkg_1377._SafeCls_1550;
   import _SafePkg_1377._SafeCls_1839;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.FullGameStatusData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2PlayerData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameObjectsData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameStatusData;
   import com.sulake.habbo.game.snowwar.arena.ISynchronizedGameEvent;
   import com.sulake.habbo.game.snowwar.arena.SynchronizedGameArena;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.events.CreateSnowballEvent;
   import com.sulake.habbo.game.snowwar.events.HumanGetsSnowballsFromMachineEvent;
   import com.sulake.habbo.game.snowwar.events.HumanLeftGameEvent;
   import com.sulake.habbo.game.snowwar.events.HumanStartsToMakeASnowballEvent;
   import com.sulake.habbo.game.snowwar.events.HumanThrowsSnowballAtHumanEvent;
   import com.sulake.habbo.game.snowwar.events.HumanThrowsSnowballAtPositionEvent;
   import com.sulake.habbo.game.snowwar.events.MachineCreatesSnowballEvent;
   import com.sulake.habbo.game.snowwar.events.NewMoveTargetEvent;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowBallGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballGivingGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballMachineGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballPileGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.TreeGameObject;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5969 implements _SafeCls_47
   {
      
      private var _SafeStr_6546:SnowWarEngine;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function _SafeCls_5969(param1:SnowWarEngine)
      {
         super();
         _SafeStr_6546 = param1;
         var _loc2_:_SafeCls_59 = _SafeStr_6546.communication;
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_382(onEnterArenaFailed));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1267(onStageRunning));
         _loc2_.addHabboConnectionMessageEvent(new Game2WeeklyLeaderboardEvent(onWeeklyLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_575(onUserJoined));
         _loc2_.addHabboConnectionMessageEvent(new Game2StartingGameFailedMessageEvent(onStartingGameFailed));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_888(onGameLongData));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_441(onPlayerExitedArena));
         _loc2_.addHabboConnectionMessageEvent(new Game2JoiningGameFailedMessageEvent(onJoiningGameFailed));
         _loc2_.addHabboConnectionMessageEvent(new Game2FriendsLeaderboardEvent(onFriendsLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new Game2TotalLeaderboardEvent(onTotalLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_351(onArenaEntered));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1088(onGameCreated));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_484(onGameStatus));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1161(onGameChat));
         _loc2_.addHabboConnectionMessageEvent(new Game2WeeklyFriendsLeaderboardEvent(onWeeklyFriendsLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_568(onGameStarted));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_551(onEnterArena));
         _loc2_.addHabboConnectionMessageEvent(new Game2WeeklyGroupLeaderboardEvent(onWeeklyGroupLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1282(onFullGameStatus));
         _loc2_.addHabboConnectionMessageEvent(new Game2GameCancelledMessageEvent(onGameCancelled));
         _loc2_.addHabboConnectionMessageEvent(new Game2AccountGameStatusMessageEvent(onAccountGameStatus));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_315(onGameEnding));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_674(onRoomEnter));
         _loc2_.addHabboConnectionMessageEvent(new Game2StartCounterMessageEvent(onLobbyCounterStart));
         _loc2_.addHabboConnectionMessageEvent(new Game2InArenaQueueMessageEvent(onInArenaQueue));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_443(onStageEnding));
         _loc2_.addHabboConnectionMessageEvent(new Game2UserBlockedMessageEvent(onPlayerBlockStatusChange));
         _loc2_.addHabboConnectionMessageEvent(new Game2UserLeftGameMessageEvent(onUserLeft));
         _loc2_.addHabboConnectionMessageEvent(new Game2TotalGroupLeaderboardEvent(onTotalGroupLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_366(onPlayerRematches));
         _loc2_.addHabboConnectionMessageEvent(new Game2GameDirectoryStatusMessageEvent(onGameDirectoryStatus));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_856(onStageStarting));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_802(onStageStillLoading));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1269(onSubscriptionStatus));
         _loc2_.addHabboConnectionMessageEvent(new Game2StopCounterMessageEvent(onLobbyCounterStop));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1101(onStageLoad));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_932(onRejoinGame));
      }
      
      public function dispose() : void
      {
         _SafeStr_6546 = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function onEnterArena(param1:_SafeCls_551) : void
      {
         var _loc3_:_SafeCls_1848 = param1.getParser();
         _SafeStr_6546.initArena(_loc3_.gameType,_loc3_.fieldType,_loc3_.numberOfTeams,_loc3_.players);
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc4_:_SafeCls_6194 = _loc2_.getCurrentStage();
         _loc4_.initialize(_SafeStr_6546.gameArena,_loc3_.gameLevel);
         _SafeStr_6546.mainView.close(false);
      }
      
      private function onEnterArenaFailed(param1:_SafeCls_382) : void
      {
         var _loc2_:_SafeCls_1888 = param1.getParser();
         var _loc3_:String = "snowwar.error.generic";
         switch(_loc2_.reason - 1)
         {
            case 0:
               _loc3_ = "snowwar.error.game_already_started";
         }
         _SafeStr_6546.alert("${" + _loc3_ + "}");
      }
      
      private function onArenaEntered(param1:_SafeCls_351) : void
      {
         var _loc2_:_SafeCls_1925 = param1.getParser();
         var _loc3_:Game2PlayerData = _loc2_.player;
      }
      
      private function onStageLoad(param1:_SafeCls_1101) : void
      {
         var _loc2_:_SafeCls_1789 = param1.getParser();
         _SafeStr_6546.initView();
      }
      
      private function onStageStillLoading(param1:_SafeCls_802) : void
      {
         var _loc2_:_SafeCls_1613 = param1.getParser();
         _SafeStr_6546.stageLoading(_loc2_.percentage,_loc2_.finishedPlayers);
      }
      
      private function onStageStarting(param1:_SafeCls_856) : void
      {
         var _loc3_:_SafeCls_1706 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On stage start: " + _loc3_.countDown);
         var _loc2_:GameObjectsData = _loc3_.gameObjects;
         initializeGameObjects(_loc2_);
         _SafeStr_6546.startStage(_loc3_.countDown);
      }
      
      private function onStageRunning(param1:_SafeCls_1267) : void
      {
         var _loc2_:_SafeCls_1700 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On stage running: " + _loc2_.timeToStageEnd);
         _SafeStr_6546.stageRunning(_loc2_.timeToStageEnd);
      }
      
      private function onStageEnding(param1:_SafeCls_443) : void
      {
         var _loc2_:_SafeCls_1807 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On stage ending: " + _loc2_.timeToNextState);
         if(_loc2_.timeToNextState == 0)
         {
            _SafeStr_6546.resetGameSession();
         }
      }
      
      private function onGameEnding(param1:_SafeCls_315) : void
      {
         var _loc2_:_SafeCls_1519 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On game ending: " + _loc2_.timeToNextState);
         _SafeStr_6546.gameOver(_loc2_.timeToNextState,_loc2_.teams,_loc2_.generalStats,_loc2_.gameResult);
      }
      
      private function onPlayerExitedArena(param1:_SafeCls_441) : void
      {
         var _loc2_:_SafeCls_1339 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On player exited arena. userId:" + _loc2_.userId + " gameObjectId:" + _loc2_.playerGameObjectId);
      }
      
      private function onRejoinGame(param1:_SafeCls_932) : void
      {
         var _loc2_:_SafeCls_1522 = param1.getParser();
         HabboGamesCom.log("Rejoin game! Room Before game: " + _loc2_.roomBeforeGame);
         _SafeStr_6546.rejoinGame(_loc2_.roomBeforeGame);
      }
      
      private function onPlayerRematches(param1:_SafeCls_366) : void
      {
         var _loc2_:_SafeCls_1942 = param1.getParser();
         HabboGamesCom.log("User " + _loc2_.userId + " rematches");
         _SafeStr_6546.playerRematches(_loc2_.userId);
      }
      
      private function onGameDirectoryStatus(param1:Game2GameDirectoryStatusMessageEvent) : void
      {
         var _loc2_:Game2GameDirectoryStatusMessageParser = param1.getParser();
         if(_loc2_.status == 0)
         {
            _SafeStr_6546.mainView.changeBlockStatus(_loc2_.blockLength);
            _SafeStr_6546.gamesPlayed = _loc2_.gamesPlayed;
            _SafeStr_6546.onGameDirectoryAvailable(true);
            _SafeStr_6546.gamesLeft(0,_loc2_.freeGamesLeft == -1,_loc2_.freeGamesLeft);
         }
         else
         {
            _SafeStr_6546.onGameDirectoryAvailable(false);
            HabboGamesCom.log("Game directory not available, status:" + _loc2_.status);
         }
      }
      
      private function onAccountGameStatus(param1:Game2AccountGameStatusMessageEvent) : void
      {
         var _loc2_:Game2AccountGameStatusMessageParser = param1.getParser();
         HabboGamesCom.log("FREE GAMES LEFT: " + _loc2_.freeGamesLeft + " OR HAS UNLIMITED GAMES: " + _loc2_.hasUnlimitedGames);
         _SafeStr_6546.gamesLeft(_loc2_.gameTypeId,_loc2_.hasUnlimitedGames,_loc2_.freeGamesLeft);
      }
      
      private function onGameCreated(param1:_SafeCls_1088) : void
      {
         var _loc2_:_SafeCls_1905 = param1.getParser();
         var _loc3_:GameLobbyData = _loc2_.gameLobbyData;
         _SafeStr_6546.createLobby(_loc3_);
      }
      
      private function onGameStarted(param1:_SafeCls_568) : void
      {
         var _loc2_:_SafeCls_1839 = param1.getParser();
         HabboGamesCom.log("Game started!");
         _SafeStr_6546.gameStarted(_loc2_.lobbyData);
      }
      
      private function onLobbyCounterStart(param1:Game2StartCounterMessageEvent) : void
      {
         var _loc2_:Game2StartCounterMessageParser = param1.getParser();
         HabboGamesCom.log("Start Lobby Counter: " + _loc2_.countDownLength);
         _SafeStr_6546.startLobbyCounter(_loc2_.countDownLength);
      }
      
      private function onLobbyCounterStop(param1:Game2StopCounterMessageEvent) : void
      {
         _SafeStr_6546.stopLobbyCounter();
      }
      
      private function onGameCancelled(param1:Game2GameCancelledMessageEvent) : void
      {
         _SafeStr_6546.gameCancelled(false);
      }
      
      private function onInArenaQueue(param1:Game2InArenaQueueMessageEvent) : void
      {
         var _loc2_:Game2InArenaQueueMessageParser = param1.getParser();
         if(_SafeStr_6546.lobbyView)
         {
            _SafeStr_6546.lobbyView.queuePosition = _loc2_.position;
         }
      }
      
      private function onUserJoined(param1:_SafeCls_575) : void
      {
         var _loc2_:_SafeCls_1452 = param1.getParser();
         _SafeStr_6546.userJoined(_loc2_.user);
      }
      
      private function onUserLeft(param1:Game2UserLeftGameMessageEvent) : void
      {
         var _loc2_:Game2UserLeftGameMessageParser = param1.getParser();
         _SafeStr_6546.userLeft(_loc2_.userId);
      }
      
      private function onGameLongData(param1:_SafeCls_888) : void
      {
         var _loc2_:_SafeCls_1550 = param1.getParser();
         var _loc3_:GameLobbyData = _loc2_.gameLobbyData;
         HabboGamesCom.log("Long data received: " + [_loc3_.fieldType,_loc3_.numberOfTeams,_loc3_.maximumPlayers]);
         _SafeStr_6546.createLobby(_loc3_);
      }
      
      private function onJoiningGameFailed(param1:Game2JoiningGameFailedMessageEvent) : void
      {
         var _loc2_:Game2JoiningGameFailedMessageParser = param1.getParser();
         var _loc3_:String = "snowwar.error.generic";
         switch(_loc2_.reason - 2)
         {
            case 0:
               _loc3_ = "snowwar.error.duplicate_machineid";
               break;
            case 4:
            case 5:
               _loc3_ = "snowwar.error.has_active_instance";
               break;
            case 6:
               _loc3_ = "snowwar.error.no_free_games_left";
         }
         _SafeStr_6546.alert("${" + _loc3_ + "}");
      }
      
      private function onStartingGameFailed(param1:Game2StartingGameFailedMessageEvent) : void
      {
         _SafeStr_6546.alert("${snowwar.error.generic}");
      }
      
      private function onPlayerBlockStatusChange(param1:Game2UserBlockedMessageEvent) : void
      {
         var _loc2_:Game2UserBlockedMessageParser = param1.getParser();
         _SafeStr_6546.mainView.changeBlockStatus(_loc2_.playerBlockLength);
      }
      
      private function onFullGameStatus(param1:_SafeCls_1282) : void
      {
         var _loc4_:GameStatusData = null;
         var _loc3_:_SafeCls_1843 = param1.getParser();
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         HabboGamesCom.log("On full game status: ");
         var _loc5_:FullGameStatusData = _loc3_.fullStatus;
         (_loc2_.getCurrentStage() as _SafeCls_6195).resetTiles();
         initializeGameObjects(_loc5_.gameObjects);
         if(_loc2_)
         {
            _loc4_ = _loc5_.gameStatus;
            _loc2_.seekToTurn(_loc4_.turn,_loc4_.checksum);
            handleGameStatus(_loc4_,true);
         }
      }
      
      private function onGameStatus(param1:_SafeCls_484) : void
      {
         var _loc2_:_SafeCls_1869 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On game status: ");
         handleGameStatus(_loc2_.status);
      }
      
      private function initializeGameObjects(param1:GameObjectsData) : void
      {
         var _loc4_:HumanGameObjectData = null;
         var _loc8_:* = false;
         var _loc16_:HumanGameObject = null;
         var _loc12_:HumanGameObject = null;
         var _loc3_:SnowballGameObjectData = null;
         var _loc11_:SnowBallGameObject = null;
         var _loc13_:HumanGameObject = null;
         var _loc7_:SnowballMachineGameObjectData = null;
         var _loc15_:SnowballMachineGameObject = null;
         var _loc9_:SnowballPileGameObjectData = null;
         var _loc5_:SnowballPileGameObject = null;
         var _loc17_:TreeGameObjectData = null;
         var _loc6_:TreeGameObject = null;
         var _loc10_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         if(!_loc10_)
         {
            return;
         }
         var _loc14_:_SafeCls_6195 = _loc10_.getCurrentStage() as _SafeCls_6195;
         _loc14_.removeAllGameObjects();
         for each(var _loc2_ in param1.gameObjects)
         {
            switch(_loc2_.type - 1)
            {
               case 0:
                  _loc3_ = _loc2_ as SnowballGameObjectData;
                  _loc11_ = new SnowBallGameObject(_loc3_.id);
                  _loc13_ = _loc14_.getGameObject(_loc3_.throwingHuman) as HumanGameObject;
                  _loc11_.initializeFromData(_loc3_,_loc13_);
                  _loc14_.addGameObject(_loc11_.gameObjectId,_loc11_);
                  HabboGamesCom.log("snowball x:" + _loc3_.locationX3D + " y:" + _loc3_.locationY3D);
                  break;
               case 1:
                  _loc17_ = _loc2_ as TreeGameObjectData;
                  _loc6_ = new TreeGameObject(_loc17_,_loc14_);
                  _loc14_.addGameObject(_loc6_.gameObjectId,_loc6_);
                  HabboGamesCom.log("tree id:" + _loc6_.gameObjectId);
                  break;
               case 2:
                  _loc9_ = _loc2_ as SnowballPileGameObjectData;
                  _loc5_ = new SnowballPileGameObject(_loc9_,_loc14_);
                  _loc14_.addGameObject(_loc9_.id,_loc5_);
                  HabboGamesCom.log("pile id:" + _loc9_.id);
                  break;
               case 3:
                  _loc7_ = _loc2_ as SnowballMachineGameObjectData;
                  _loc15_ = new SnowballMachineGameObject(_loc7_,_loc14_);
                  _loc14_.addGameObject(_loc7_.id,_loc15_);
                  HabboGamesCom.log("machine id:" + _loc7_.id);
                  break;
               case 4:
                  _loc4_ = _loc2_ as HumanGameObjectData;
                  _loc8_ = _loc4_.name == _SafeStr_6546.sessionDataManager.userName;
                  if(_loc8_)
                  {
                     _SafeStr_6546.ownId = _loc4_.id;
                  }
                  _loc16_ = new HumanGameObject(_loc14_,_loc4_,false,_SafeStr_6546);
                  _loc14_.addGameObject(_loc16_.gameObjectId,_loc16_);
                  _loc16_.visualizationMode = 0;
                  if(_loc8_ && _SafeStr_6546.isGhostEnabled)
                  {
                     if(_SafeStr_6546.isGhostVisualizationEnabled)
                     {
                        _loc16_.visualizationMode = 1;
                     }
                     else
                     {
                        _loc16_.visualizationMode = 2;
                     }
                     if(_SafeStr_6546.gameArena.getCurrentStage().getGameObject(_loc16_.ghostObjectId) == null)
                     {
                        _loc12_ = new HumanGameObject(_loc14_,_loc4_,true,_SafeStr_6546);
                        _loc12_.gameObjectId = _loc16_.ghostObjectId;
                        _loc14_.addGameObject(_loc12_.gameObjectId,_loc12_);
                     }
                  }
                  HabboGamesCom.log("human id:" + _loc4_.id + " x:" + _loc4_.currentLocationX + " y:" + _loc4_.currentLocationY);
                  break;
               default:
                  HabboGamesCom.log("Unkonwn game-object:" + _loc2_.type);
            }
         }
      }
      
      private function handleGameStatus(param1:GameStatusData, param2:Boolean = false) : void
      {
         var _loc11_:Array = null;
         var _loc3_:_SafeCls_58 = param1.events as _SafeCls_58;
         var _loc4_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         if(!_loc4_)
         {
            return;
         }
         var _loc10_:int = param1.turn;
         for each(var _loc5_ in _loc3_.getKeys())
         {
            _loc11_ = _loc3_.getValue(_loc5_) as Array;
            for each(var _loc9_ in _loc11_)
            {
               switch(_loc9_.id - 1)
               {
                  case 0:
                     var _loc7_:ISynchronizedGameEvent = handleHumanLeftGameEvent(_loc9_ as HumanLeftGameEventData);
                     break;
                  case 1:
                     _loc7_ = handleNewMoveTargetEvent(_loc9_ as NewMoveTargetEventData);
                     break;
                  case 2:
                     _loc7_ = handleThrowSnowballAtHuman(_loc9_ as HumanThrowsSnowballAtHumanEventData);
                     var _loc6_:ISynchronizedGameEvent = handleGhostThrowSnowballAtHuman(_loc9_ as HumanThrowsSnowballAtHumanEventData);
                     break;
                  case 3:
                     _loc7_ = handleThrowSnowballAtPosition(_loc9_ as HumanThrowsSnowballAtPositionEventData);
                     _loc6_ = handleGhostThrowSnowballAtPosition(_loc9_ as HumanThrowsSnowballAtPositionEventData);
                     break;
                  case 6:
                     _loc7_ = handleHumanStartsToMakeASnowball(_loc9_ as HumanStartsToMakeASnowballEventData);
                     _loc6_ = handleGhostStartsToMakeASnowball(_loc9_ as HumanStartsToMakeASnowballEventData);
                     break;
                  case 7:
                     _loc7_ = handleCreateSnowballEvent(_loc9_ as CreateSnowballEventData);
                     break;
                  case 10:
                     _loc7_ = handleMachineCreatesSnowballEvent(_loc9_ as MachineCreatesSnowballEventData);
                     break;
                  case 11:
                     _loc7_ = handleHumanGetsSnowballFromMachineEvent(_loc9_ as HumanGetsSnowballsFromMachineEventData);
                     break;
                  default:
                     HabboGamesCom.log("Unknown event id " + _loc9_.id);
               }
            }
         }
         var _loc8_:int = param1.checksum;
         _SafeStr_6546.nextTurn(_loc10_,_loc8_,param2);
      }
      
      private function handleHumanGetsSnowballFromMachineEvent(param1:HumanGetsSnowballsFromMachineEventData) : HumanGetsSnowballsFromMachineEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc3_:_SafeCls_6194 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         var _loc5_:SnowballGivingGameObject = _loc3_.getGameObject(param1.snowBallMachineReference) as SnowballGivingGameObject;
         return new HumanGetsSnowballsFromMachineEvent(_loc4_,_loc5_);
      }
      
      private function handleMachineCreatesSnowballEvent(param1:MachineCreatesSnowballEventData) : MachineCreatesSnowballEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc3_:_SafeCls_6194 = _loc2_.getCurrentStage();
         var _loc4_:SnowballMachineGameObject = _loc3_.getGameObject(param1.snowBallMachineReference) as SnowballMachineGameObject;
         return new MachineCreatesSnowballEvent(_loc4_);
      }
      
      private function handleThrowSnowballAtPosition(param1:HumanThrowsSnowballAtPositionEventData) : HumanThrowsSnowballAtPositionEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc3_:_SafeCls_6194 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new HumanThrowsSnowballAtPositionEvent(_loc4_,param1.targetX,param1.targetY,param1.trajectory);
      }
      
      private function handleThrowSnowballAtHuman(param1:HumanThrowsSnowballAtHumanEventData) : HumanThrowsSnowballAtHumanEvent
      {
         var _loc3_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc4_:_SafeCls_6194 = _loc3_.getCurrentStage();
         var _loc5_:HumanGameObject = _loc4_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         var _loc2_:HumanGameObject = _loc4_.getGameObject(param1.targetHumanGameObjectId) as HumanGameObject;
         return new HumanThrowsSnowballAtHumanEvent(_loc5_,_loc2_,param1.trajectory);
      }
      
      private function handleHumanStartsToMakeASnowball(param1:HumanStartsToMakeASnowballEventData) : HumanStartsToMakeASnowballEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc3_:_SafeCls_6194 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new HumanStartsToMakeASnowballEvent(_loc4_);
      }
      
      private function handleCreateSnowballEvent(param1:CreateSnowballEventData) : CreateSnowballEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc3_:_SafeCls_6194 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new CreateSnowballEvent(param1.snowBallGameObjectId,_loc4_,param1.targetX,param1.targetY,param1.trajectory);
      }
      
      private function handleNewMoveTargetEvent(param1:NewMoveTargetEventData) : NewMoveTargetEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc3_:_SafeCls_6194 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new NewMoveTargetEvent(_loc4_,param1.x,param1.y);
      }
      
      private function handleHumanLeftGameEvent(param1:HumanLeftGameEventData) : HumanLeftGameEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_6546.gameArena;
         var _loc3_:_SafeCls_6194 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new HumanLeftGameEvent(_loc4_);
      }
      
      private function handleGhostThrowSnowballAtPosition(param1:HumanThrowsSnowballAtPositionEventData) : HumanThrowsSnowballAtPositionEvent
      {
         var _loc2_:SynchronizedGameArena = null;
         var _loc3_:_SafeCls_6194 = null;
         if(_SafeStr_6546.isGhostEnabled)
         {
            _loc2_ = _SafeStr_6546.gameArena;
            _loc3_ = _loc2_.getCurrentStage();
            if(param1.humanGameObjectId == _SafeStr_6546.ownId)
            {
               return new HumanThrowsSnowballAtPositionEvent(_SafeStr_6546.getGhostPlayer(),param1.targetX,param1.targetY,param1.trajectory);
            }
         }
         return null;
      }
      
      private function handleGhostThrowSnowballAtHuman(param1:HumanThrowsSnowballAtHumanEventData) : HumanThrowsSnowballAtHumanEvent
      {
         var _loc3_:SynchronizedGameArena = null;
         var _loc4_:_SafeCls_6194 = null;
         var _loc2_:HumanGameObject = null;
         if(_SafeStr_6546.isGhostEnabled)
         {
            _loc3_ = _SafeStr_6546.gameArena;
            _loc4_ = _loc3_.getCurrentStage();
            _loc2_ = _loc4_.getGameObject(param1.targetHumanGameObjectId) as HumanGameObject;
            if(param1.humanGameObjectId == _SafeStr_6546.ownId)
            {
               return new HumanThrowsSnowballAtHumanEvent(_SafeStr_6546.getGhostPlayer(),_loc2_,param1.trajectory);
            }
         }
         return null;
      }
      
      private function handleGhostStartsToMakeASnowball(param1:HumanStartsToMakeASnowballEventData) : HumanStartsToMakeASnowballEvent
      {
         var _loc2_:SynchronizedGameArena = null;
         var _loc3_:_SafeCls_6194 = null;
         var _loc4_:HumanGameObject = null;
         if(_SafeStr_6546.isGhostEnabled)
         {
            _loc2_ = _SafeStr_6546.gameArena;
            _loc3_ = _loc2_.getCurrentStage();
            _loc4_ = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
            if(param1.humanGameObjectId == _SafeStr_6546.ownId)
            {
               return new HumanStartsToMakeASnowballEvent(_SafeStr_6546.getGhostPlayer());
            }
         }
         return null;
      }
      
      private function onGameChat(param1:_SafeCls_1161) : void
      {
         var _loc2_:_SafeCls_1677 = param1.getParser();
         if(_SafeStr_6546 != null)
         {
            _SafeStr_6546.addChatMessage(_loc2_.userId,_loc2_.chatMessage);
         }
      }
      
      private function onSubscriptionStatus(param1:_SafeCls_1269) : void
      {
         if(_SafeStr_6546 != null)
         {
            _SafeStr_6546.send(new Game2GetAccountGameStatusMessageComposer(0));
            if(_SafeStr_6546.mainView.gameLobbyWindowActive)
            {
               return;
            }
            if(!_SafeStr_6546.gameCenterEnabled)
            {
               _SafeStr_6546.mainView.openMainWindow(false);
            }
         }
      }
      
      private function onRoomEnter(param1:_SafeCls_674) : void
      {
         _SafeStr_6546.promoteGame();
      }
      
      private function onFriendsLeaderboard(param1:Game2FriendsLeaderboardEvent) : void
      {
         var _loc2_:Game2LeaderboardParser = param1.getParser();
         if(_SafeStr_6546.leaderboard)
         {
            _SafeStr_6546.leaderboard.addFriendAllTimeData(_loc2_.leaderboard,_loc2_.totalListSize);
         }
      }
      
      private function onTotalLeaderboard(param1:Game2TotalLeaderboardEvent) : void
      {
         var _loc2_:Game2LeaderboardParser = param1.getParser();
         if(_SafeStr_6546.leaderboard)
         {
            _SafeStr_6546.leaderboard.addAllTimeData(_loc2_.leaderboard,_loc2_.totalListSize);
         }
      }
      
      private function onTotalGroupLeaderboard(param1:Game2TotalGroupLeaderboardEvent) : void
      {
         var _loc2_:Game2GroupLeaderboardParser = param1.getParser();
         if(_SafeStr_6546.leaderboard)
         {
            _SafeStr_6546.leaderboard.addAllTimeGroupData(_loc2_.leaderboard,_loc2_.totalListSize,_loc2_.favouriteGroupId);
         }
      }
      
      private function onWeeklyGroupLeaderboard(param1:Game2WeeklyGroupLeaderboardEvent) : void
      {
         var _loc2_:Game2WeeklyGroupLeaderboardParser = param1.getParser();
         if(_SafeStr_6546.leaderboard)
         {
            _SafeStr_6546.leaderboard.addWeeklyGroupData(_loc2_.year,_loc2_.week,_loc2_.leaderboard,_loc2_.totalListSize,_loc2_.maxOffset,_loc2_.minutesUntilReset,_loc2_.favouriteGroupId);
         }
      }
      
      private function onWeeklyLeaderboard(param1:Game2WeeklyLeaderboardEvent) : void
      {
         var _loc2_:Game2WeeklyLeaderboardParser = param1.getParser();
         if(_SafeStr_6546.leaderboard)
         {
            _SafeStr_6546.leaderboard.addWeeklyData(_loc2_.year,_loc2_.week,_loc2_.leaderboard,_loc2_.totalListSize,_loc2_.maxOffset,_loc2_.minutesUntilReset);
         }
      }
      
      private function onWeeklyFriendsLeaderboard(param1:Game2WeeklyFriendsLeaderboardEvent) : void
      {
         var _loc2_:Game2WeeklyLeaderboardParser = param1.getParser();
         if(_SafeStr_6546.leaderboard)
         {
            _SafeStr_6546.leaderboard.addFriendWeeklyData(_loc2_.year,_loc2_.week,_loc2_.leaderboard,_loc2_.totalListSize,_loc2_.maxOffset,_loc2_.minutesUntilReset);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_315 = "_-52v"
 * @identifier _SafeCls_351 = "_-Co"
 * @identifier _SafeCls_366 = "_-uF"
 * @identifier _SafeCls_382 = "_-dp"
 * @identifier _SafeCls_441 = "_-U11"
 * @identifier _SafeCls_443 = "_-w1J"
 * @identifier _SafeCls_484 = "_-I2P"
 * @identifier _SafeCls_551 = "_-c1s"
 * @identifier _SafeCls_568 = "_-65"
 * @identifier _SafeCls_575 = "_-2B"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_802 = "_-2t"
 * @identifier _SafeCls_856 = "_-VG"
 * @identifier _SafeCls_888 = "_-I0"
 * @identifier _SafeCls_932 = "_-Vb"
 * @identifier _SafeCls_1088 = "_-4g"
 * @identifier _SafeCls_1101 = "_-d1o"
 * @identifier _SafeCls_1161 = "_-Mq"
 * @identifier _SafeCls_1267 = "_-F6"
 * @identifier _SafeCls_1269 = "_-N1r"
 * @identifier _SafeCls_1282 = "_-224"
 * @identifier _SafeCls_1339 = "_-D9"
 * @identifier _SafeCls_1452 = "_-11d"
 * @identifier _SafeCls_1519 = "_-W1P"
 * @identifier _SafeCls_1522 = "_-bH"
 * @identifier _SafeCls_1550 = "_-SI"
 * @identifier _SafeCls_1613 = "_-K2K"
 * @identifier _SafeCls_1677 = "_-O2W"
 * @identifier _SafeCls_1700 = "_-4X"
 * @identifier _SafeCls_1706 = "_-Fb"
 * @identifier _SafeCls_1789 = "_-4d"
 * @identifier _SafeCls_1807 = "_-B12"
 * @identifier _SafeCls_1839 = "_-vp"
 * @identifier _SafeCls_1843 = "_-UW"
 * @identifier _SafeCls_1848 = "_-Gl"
 * @identifier _SafeCls_1869 = "_-UZ"
 * @identifier _SafeCls_1888 = "_-NJ"
 * @identifier _SafeCls_1905 = "_-O2b"
 * @identifier _SafeCls_1925 = "_-a10"
 * @identifier _SafeCls_1942 = "_-42f"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_233 = "_-F18"
 * @identifier _SafePkg_305 = "_-F2R"
 * @identifier _SafePkg_316 = "_-Nk"
 * @identifier _SafePkg_424 = "_-H1u"
 * @identifier _SafePkg_485 = "_-N24"
 * @identifier _SafePkg_1340 = "_-a0"
 * @identifier _SafePkg_1377 = "_-mU"
 * @identifier _SafePkg_1460 = "_-KJ"
 * @identifier _SafePkg_1844 = "_-f1r"
 * @identifier _SafePkg_2096 = "_-A1H"
 * @identifier _SafePkg_2106 = "_-B8"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6546 = "_-Pi"
 */
