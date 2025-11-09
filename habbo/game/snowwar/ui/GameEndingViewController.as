package com.sulake.habbo.game.snowwar.ui
{
   import _SafePkg_233.Game2GetAccountGameStatusMessageComposer;
   import _SafePkg_233._SafeCls_823;
   import _SafePkg_291.Game2ExitGameMessageComposer;
   import _SafePkg_296._SafeCls_1158;
   import _SafePkg_156._SafeCls_720;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.avatar._SafeCls_6023;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2GameResult;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2SnowWarGameStats;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2TeamPlayerData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2TeamScoreData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyPlayerData;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.SnowWarAnimatedWindowElement;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class GameEndingViewController implements _SafeCls_47, _SafeCls_4502
   {
      
      private static const NUMBER_OF_TEAMS:uint = 2;
      
      private static const STATE_RESULTS:int = 0;
      
      private static const STATE_RESULTS_PENDING_REMATCH:int = 1;
      
      private static const STATE_WAITING:int = 2;
      
      private static const STATE_LOBBY:int = 3;
      
      private static const STATE_LOADING:int = 4;
      
      private static const STATE_AFTER_SKI:int = 5;
      
      private static const _SafeStr_10356:int = 1;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6568:SnowWarEngine;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _teams:Array;
      
      private var _players:Dictionary;
      
      private var _SafeStr_8033:BackgroundViewController;
      
      private var _SafeStr_3253:Game2GameResult;
      
      private var _SafeStr_7577:Timer;
      
      private var _SafeStr_3574:int = 0;
      
      private var _SafeStr_2288:int = 0;
      
      private var _lobbyPlayers:_SafeCls_58;
      
      private var _SafeStr_7150:_SafeCls_58;
      
      private var _SafeStr_10156:int = 1;
      
      public function GameEndingViewController(param1:SnowWarEngine, param2:Array, param3:Game2SnowWarGameStats, param4:Game2GameResult, param5:int)
      {
         super();
         _teams = param2;
         _players = new Dictionary();
         _SafeStr_6568 = param1;
         _SafeStr_3253 = param4;
         _SafeStr_7150 = new _SafeCls_58();
         param1.roomUI.visible = false;
         param1.windowManager.getDesktop(1).visible = false;
         _SafeStr_8033 = new BackgroundViewController(_SafeStr_6568);
         _SafeStr_8033.background.visible = true;
         createMainView();
         for each(var _loc6_ in param2)
         {
            addTeamScores(_loc6_);
         }
         var _loc7_:ITextWindow = getElement(_window,"endingInformation") as ITextWindow;
         if(_SafeStr_3253.resultType == 2)
         {
            WindowUtils.colorStrokes(_loc7_.parent,getNeutralTeamColor());
            WindowUtils.setCaption(_loc7_,"${snowwar.result.tie}");
         }
         else
         {
            WindowUtils.colorStrokes(_loc7_.parent,getTeamColor(_SafeStr_3253.winnerId));
            WindowUtils.setCaption(_loc7_,"${snowwar.team_" + _SafeStr_3253.winnerId + "_wins}");
         }
         showMostHits(param3.playerWithMostHits);
         showMostKills(param3.playerWithMostKills);
         startResultsCountDown(param5);
         if(_SafeStr_6568.hasUnlimitedGames)
         {
            WindowUtils.hideElement(_window,"statusContainer");
         }
         else
         {
            WindowUtils.showElement(_window,"statusContainer");
            _SafeStr_6568.communication.connection.send(new Game2GetAccountGameStatusMessageComposer(0));
         }
         updateGamesLeft();
      }
      
      public function dispose() : void
      {
         _SafeStr_6568.windowManager.getDesktop(1).visible = true;
         disposeCountDownTimer();
         if(_SafeStr_7150)
         {
            for each(var _loc1_ in _SafeStr_7150)
            {
               _loc1_.dispose();
            }
            _SafeStr_7150.dispose();
            _SafeStr_7150 = null;
         }
         if(_SafeStr_8033)
         {
            _SafeStr_8033.dispose();
            _SafeStr_8033 = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _teams = null;
         _players = null;
         _SafeStr_3253 = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function createMainView() : void
      {
         _window = WindowUtils.createWindow("snowwar_ending") as _SafeCls_5986;
         _window.x = (_window.desktop.width - _window.width) / 2;
         _window.y = _window.desktop.height > 685 ? 115 : 10;
         _window.findChildByName("leave_link_region").procedure = onCancel;
         _window.findChildByName("button_rematch").addEventListener("WME_CLICK",onJoinRematch);
         _window.findChildByName("button_play_again").addEventListener("WME_CLICK",onPlayAgain);
         _window.findChildByName("button_buy_games").addEventListener("WME_CLICK",onBuyMoreGames);
         _window.findChildByName("loadingContainer").visible = false;
         _window.findChildByName("statusContainer").addEventListener("WME_CLICK",onGetMore);
      }
      
      private function onJoinRematch(param1:WindowMouseEvent = null, param2:_SafeCls_5959 = null) : void
      {
         if(_SafeStr_6568.freeGamesLeft == 0)
         {
            onGetMore(param1);
         }
         else
         {
            _SafeStr_2288 = 1;
            _SafeStr_6568.sendRejoinGame();
            var _loc3_:_SafeCls_5959 = _window.findChildByName("button_rematch");
            null.color = 13421772;
            null.disable();
            _window.findChildByName("statusContainer").visible = false;
         }
      }
      
      private function onPlayAgain(param1:_SafeCls_5966 = null, param2:_SafeCls_5959 = null) : void
      {
         _SafeStr_6568.startQuickServerGame();
         _window.findChildByName("button_play_again").visible = false;
         _window.findChildByName("statusContainer").visible = false;
      }
      
      private function onBuyMoreGames(param1:WindowMouseEvent) : void
      {
         onGetMore(param1);
      }
      
      private function updateGettingMoreGamesOption() : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName("button_rematch");
         var _loc1_:_SafeCls_5959 = _window.findChildByName("button_buy_games");
         var _loc3_:_SafeCls_5959 = _window.findChildByName("status.text_get_vip");
         var _loc4_:_SafeCls_5959 = _window.findChildByName("status.text_get_more_games");
         _loc2_.visible = false;
         _loc1_.visible = false;
         _loc3_.visible = false;
         _loc4_.visible = false;
         switch(_SafeStr_10156 - 1)
         {
            case 0:
               if(_SafeStr_6568.freeGamesLeft == 0)
               {
                  _loc1_.visible = true;
               }
               else
               {
                  _loc2_.visible = true;
               }
               _loc4_.visible = true;
               break;
            default:
               _loc2_.visible = true;
               _loc3_.visible = true;
         }
      }
      
      private function onCancel(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         onClose(true);
      }
      
      public function onClose(param1:Boolean) : void
      {
         if(param1)
         {
            _SafeStr_6568.gameCancelled(true);
            if(_SafeStr_2288 == 3 || _SafeStr_2288 == 2)
            {
               _SafeStr_6568.communication.connection.send(new _SafeCls_823());
               if(_SafeStr_6568.roomBeforeGame > -1)
               {
                  _SafeStr_6568.communication.connection.send(new _SafeCls_720(_SafeStr_6568.roomBeforeGame,false,true));
               }
            }
            else if(_SafeStr_2288 == 5)
            {
               if(_SafeStr_6568.roomBeforeGame > -1)
               {
                  _SafeStr_6568.communication.connection.send(new _SafeCls_720(_SafeStr_6568.roomBeforeGame,false,true));
               }
               else
               {
                  _SafeStr_6568.communication.connection.send(new Game2ExitGameMessageComposer());
               }
            }
            else
            {
               _SafeStr_6568.communication.connection.send(new Game2ExitGameMessageComposer());
            }
            disposeCountDownTimer();
         }
      }
      
      private function disposeCountDownTimer() : void
      {
         if(_SafeStr_7577)
         {
            _SafeStr_7577.removeEventListener("timer",onTick);
            _SafeStr_7577.stop();
            _SafeStr_7577 = null;
            _SafeStr_3574 = 0;
         }
      }
      
      private function addTeamScores(param1:Game2TeamScoreData) : void
      {
         var _loc2_:int = param1.teamReference;
         for each(var _loc3_ in param1.players)
         {
            addPlayerScore(_loc3_);
         }
         WindowUtils.setCaption(getElement(_window,"team" + _loc2_ + "Score"),param1.score.toString());
      }
      
      private function addPlayerScore(param1:Game2TeamPlayerData) : void
      {
         _players[param1.userId] = param1;
         var _loc6_:IItemListWindow = _window.findChildByName("team" + param1.teamId + "PlayersList") as IItemListWindow;
         var _loc5_:IItemListWindow = WindowUtils.createWindow("snowwar_results_player_team_" + param1.teamId) as IItemListWindow;
         var _loc7_:_SafeCls_5986 = _loc5_.getListItemByName("playerImageContainer") as _SafeCls_5986;
         var _loc4_:_SafeCls_5986 = _loc5_.getListItemByName("playerDataContainer") as _SafeCls_5986;
         var _loc2_:_SafeCls_5986 = _loc5_.getListItemByName("playerScoreContainer") as _SafeCls_5986;
         WindowUtils.setElementImage(getElement(_loc7_,"playerImage"),getAvatarFigure(param1.teamId,param1.figure,param1.gender),0,0,0);
         WindowUtils.setCaption(getElement(_loc4_,"playerName"),param1.userName);
         WindowUtils.hideElement(_loc4_,"playerTotalStats");
         WindowUtils.setCaption(getElement(_loc4_,"playerHits"),param1.playerStats.snowballHits.toString());
         WindowUtils.setCaption(getElement(_loc4_,"playerKills"),param1.playerStats.kills.toString());
         WindowUtils.setCaption(getElement(_loc2_,"playerScore"),param1.score.toString());
         var _loc3_:_SafeCls_5986 = _loc7_.findChildByName("addFriend") as _SafeCls_5986;
         if(_SafeStr_6568.friendList.canBeAskedForAFriend(param1.userId) && param1.userId != _SafeStr_6568.sessionDataManager.userId)
         {
            _loc3_.id = param1.userId;
            _loc3_.getChildAt(0).id = param1.teamId;
            _loc3_.addEventListener("WME_CLICK",onAddFriendClick);
            _loc3_.addEventListener("WME_OVER",onAddFriendOver);
            _loc3_.addEventListener("WME_OUT",onAddFriendOut);
            _loc3_.visible = true;
         }
         _loc6_.addListItem(_loc5_);
         _loc5_.name = "player" + param1.userId;
      }
      
      private function onAddFriendClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:int = param1.window.id;
         var _loc3_:Game2TeamPlayerData = _players[_loc2_];
         if(_loc3_)
         {
            _SafeStr_6568.friendList.askForAFriend(_loc2_,_loc3_.userName);
            _SafeStr_6568.communication.connection.send(new _SafeCls_1158("GameFramework","SnowStorm","gameFramework.sendFriendRequest.rematchView"));
            _SafeStr_6568.addChatMessage(_loc2_,"${snowwar.friend_request.sent}",true);
         }
         param1.window.visible = false;
      }
      
      private function onAddFriendOver(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5959 = (param1.window as _SafeCls_5986).getChildAt(0);
         WindowUtils.setElementImage(_loc2_,getBitmap("add_friend_icon_green"));
      }
      
      private function onAddFriendOut(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5959 = (param1.window as _SafeCls_5986).getChildAt(0);
         var _loc3_:String = "add_friend_icon_" + (_loc2_.id == 1 ? "blue" : "red");
         WindowUtils.setElementImage(_loc2_,getBitmap(_loc3_));
      }
      
      private function showMostHits(param1:int) : void
      {
         var _loc3_:Game2TeamPlayerData = _players[param1];
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _window.findChildByName("mostHitsContainer") as _SafeCls_5986;
         if(_loc3_.playerStats.snowballHits == 0)
         {
            _loc2_.visible = false;
            return;
         }
         WindowUtils.setElementImage(getElement(_loc2_,"backgroundImage"),getBitmap(getPlayerImageBackground(_loc3_.teamId)));
         WindowUtils.setElementImage(getElement(_loc2_,"playerImage"),getAvatarFigure(_loc3_.teamId,_loc3_.figure,_loc3_.gender),0,0,0);
         WindowUtils.setCaption(getElement(_loc2_,"playerName"),_loc3_.userName);
         WindowUtils.colorStrokes(_loc2_,getTeamColor(_loc3_.teamId));
      }
      
      private function showMostKills(param1:int) : void
      {
         var _loc3_:Game2TeamPlayerData = _players[param1];
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _window.findChildByName("mostKillsContainer") as _SafeCls_5986;
         if(_loc3_.playerStats.kills == 0)
         {
            _loc2_.visible = false;
            return;
         }
         WindowUtils.setElementImage(getElement(_loc2_,"backgroundImage"),getBitmap(getPlayerImageBackground(_loc3_.teamId)));
         WindowUtils.setElementImage(getElement(_loc2_,"playerImage"),getAvatarFigure(_loc3_.teamId,_loc3_.figure,_loc3_.gender),0,0,0);
         WindowUtils.setCaption(getElement(_loc2_,"playerName"),_loc3_.userName);
         WindowUtils.colorStrokes(_loc2_,getTeamColor(_loc3_.teamId));
      }
      
      private function getPlayerImageBackground(param1:int) : String
      {
         var _loc2_:String = null;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = "blue_square";
               break;
            case 1:
               _loc2_ = "red_square";
               break;
            default:
               _loc2_ = "blue_square";
         }
         return _loc2_;
      }
      
      private function getNeutralTeamColor() : uint
      {
         return 8227482;
      }
      
      private function getTeamColor(param1:int) : uint
      {
         switch(param1 - 1)
         {
            case 0:
               return 4279269292;
            case 1:
               return 4294797401;
            default:
               return 4279269292;
         }
      }
      
      private function getTeamPlayerDirection(param1:int) : uint
      {
         switch(param1 - 1)
         {
            case 0:
               return 2;
            case 1:
               return 4;
            default:
               return 2;
         }
      }
      
      private function getAvatarFigure(param1:int, param2:String, param3:String) : BitmapData
      {
         var _loc4_:_SafeCls_6023 = _SafeStr_6568.avatarManager.createFigureContainer(param2);
         switch(param1 - 1)
         {
            case 0:
               _loc4_.updatePart("ch",20000,[1]);
               break;
            case 1:
               _loc4_.updatePart("ch",20001,[1]);
               break;
            default:
               _loc4_.updatePart("ch",20000,[1]);
         }
         _loc4_.removePart("cc");
         var _loc5_:_SafeCls_5991 = _SafeStr_6568.avatarManager.createAvatarImage(_loc4_.getFigureString(),"h_50",param3,this);
         if(_loc5_)
         {
            _loc5_.setDirection("full",getTeamPlayerDirection(param1));
            return _loc5_.getCroppedImage("full");
         }
         return null;
      }
      
      private function getElement(param1:_SafeCls_5986, param2:String) : _SafeCls_5959
      {
         return param1 != null ? param1.findChildByName(param2) : null;
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         var _loc2_:IAsset = _SafeStr_6568.assets.getAssetByName(param1);
         if(_loc2_)
         {
            return _loc2_.content as BitmapData;
         }
         return null;
      }
      
      public function avatarImageReady(param1:String) : void
      {
      }
      
      public function playerRematches(param1:int) : void
      {
         var _loc3_:IItemListWindow = _window.findChildByName("player" + param1) as IItemListWindow;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc6_:Game2TeamPlayerData = _players[param1];
         if(_loc6_ == null)
         {
            return;
         }
         _loc6_.willRejoin = true;
         var _loc2_:_SafeCls_5986 = _loc3_.getListItemByName("playerScoreContainer") as _SafeCls_5986;
         var _loc4_:_SafeCls_6139 = getElement(_loc2_,"playerScoreGlow") as _SafeCls_6139;
         if(!_SafeStr_7150.hasKey(_loc4_))
         {
            var _loc5_:SnowWarAnimatedWindowElement = new SnowWarAnimatedWindowElement(_SafeStr_6568.assets,_loc4_,"rematch_",6,100,true);
            _SafeStr_7150.add(_loc4_,null);
         }
      }
      
      public function changeToWaitState(param1:Boolean) : void
      {
         if(!param1)
         {
            return changeToAfterSkiState();
         }
         _SafeStr_2288 = 2;
         stopResultsCountDown();
         var _loc5_:Array = [];
         var _loc10_:int = 0;
         var _loc9_:Dictionary = _players;
         for each(var _loc8_ in _loc9_)
         {
            var _loc6_:IItemListWindow = _window.findChildByName("team" + _loc8_.teamId + "PlayersList") as IItemListWindow;
            var _loc3_:IItemListWindow = _window.findChildByName("player" + _loc8_.userId) as IItemListWindow;
         }
         for each(var _loc7_ in _loc5_)
         {
            delete _players[_loc7_];
         }
         WindowUtils.hideElement(_window,"buttonsContainer");
         WindowUtils.hideElement(_window,"mostKillsContainer");
         WindowUtils.hideElement(_window,"mostHitsContainer");
         WindowUtils.hideElement(_window,"team1Score");
         WindowUtils.hideElement(_window,"team2Score");
         WindowUtils.setCaption(getElement(_window,"endingInformation"),"${snowwar.lobby_waiting_for_more_players}");
      }
      
      private function changeToAfterSkiState() : void
      {
         _SafeStr_2288 = 5;
         if(_SafeStr_7150)
         {
            for each(var _loc2_ in _SafeStr_7150)
            {
               _loc2_.dispose();
            }
            _SafeStr_7150.reset();
         }
         hideChatInput();
         if(_SafeStr_6568.freeGamesLeft == 0)
         {
            return;
         }
         _window.findChildByName("button_rematch").visible = false;
         _window.findChildByName("button_play_again").visible = true;
         var _loc1_:_SafeCls_5959 = _window.findChildByName("button_play_again");
         _loc1_.enable();
         _loc1_.color = 5622784;
      }
      
      private function updateDialog() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         var _loc1_:ITextWindow = _window.findChildByName("endingInformation") as ITextWindow;
         var _loc2_:ITextWindow = _window.findChildByName("endingInformation_stroke") as ITextWindow;
         _loc1_.fontSize = 28;
         _loc2_.fontSize = 28;
         if(_SafeStr_6568.freeGamesLeft == 0)
         {
            WindowUtils.setCaption(getElement(_window,"button_rematch"),"${catalog.vip.buy.title}");
         }
         else if(_SafeStr_2288 == 0)
         {
            _SafeStr_6568.localization.registerParameter("snowwar.rematch","seconds",_SafeStr_3574.toString());
            WindowUtils.setCaption(getElement(_window,"button_rematch"),"${snowwar.rematch}");
         }
         else if(_SafeStr_2288 == 1)
         {
            _SafeStr_6568.localization.registerParameter("snowwar.please_wait","seconds",_SafeStr_3574.toString());
            WindowUtils.setCaption(getElement(_window,"button_rematch"),"${snowwar.please_wait}");
         }
         else if(_SafeStr_2288 == 3)
         {
            _SafeStr_6568.localization.registerParameter("snowwar.lobby_game_start_countdown","seconds",_SafeStr_3574.toString());
            WindowUtils.setCaption(getElement(_window,"endingInformation"),"${snowwar.lobby_game_start_countdown}");
            _loc1_.fontSize = 22;
            _loc2_.fontSize = 22;
         }
         else if(_SafeStr_2288 == 2)
         {
            WindowUtils.setCaption(getElement(_window,"endingInformation"),"${snowwar.lobby_waiting_for_more_players}");
            _loc1_.fontSize = 22;
            _loc2_.fontSize = 22;
         }
      }
      
      private function startCountDownTimer(param1:int) : void
      {
         disposeCountDownTimer();
         _SafeStr_7577 = new Timer(1000,param1);
         _SafeStr_7577.addEventListener("timer",onTick);
         _SafeStr_7577.start();
         _SafeStr_3574 = param1;
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(_SafeStr_3574 && _SafeStr_3574 > 0)
         {
            _SafeStr_3574 = _SafeStr_3574 - 1;
            HabboGamesCom.log("On results window tick " + _SafeStr_3574);
            updateDialog();
         }
      }
      
      private function startResultsCountDown(param1:int) : void
      {
         startCountDownTimer(param1);
         updateDialog();
      }
      
      private function stopResultsCountDown() : void
      {
         disposeCountDownTimer();
         updateDialog();
      }
      
      public function startLobbyCountDown(param1:int) : void
      {
         _SafeStr_2288 = 3;
         startCountDownTimer(param1);
         updateDialog();
      }
      
      public function stopLobbyCountDown() : void
      {
         disposeCountDownTimer();
         updateDialog();
      }
      
      public function changeToLobbyState(param1:GameLobbyData) : void
      {
         _SafeStr_2288 = 3;
         _lobbyPlayers = new _SafeCls_58();
         var _loc3_:Array = [];
         var _loc8_:int = 0;
         var _loc7_:Dictionary = _players;
         for each(var _loc6_ in _loc7_)
         {
            var _loc4_:IItemListWindow = _window.findChildByName("team" + _loc6_.teamId + "PlayersList") as IItemListWindow;
            var _loc2_:IItemListWindow = _window.findChildByName("player" + _loc6_.userId) as IItemListWindow;
         }
         for each(var _loc5_ in _loc3_)
         {
            delete _players[_loc5_];
         }
         _window.findChildByName("loadingContainer").visible = true;
         WindowUtils.hideElement(_window.findChildByName("loadingContainer") as _SafeCls_5986,"loadingText");
         WindowUtils.setCaption(_window.findChildByName("arenaName"),_SafeStr_6568.getArenaName(param1));
         WindowUtils.colorStrokes(getElement(_window,"headerContainer"),getTeamColor(1));
         WindowUtils.setElementImage(_window.findChildByName("arenaPreview"),getBitmap("arena_" + param1.fieldType + "_preview"));
      }
      
      public function playerJoined(param1:GameLobbyPlayerData) : void
      {
         if(param1)
         {
            _lobbyPlayers.add(param1.userId,param1);
            renderLobbyPlayers();
         }
      }
      
      public function playerLeft(param1:int) : void
      {
         var _loc2_:GameLobbyPlayerData = _lobbyPlayers[param1];
         if(_loc2_ != null)
         {
            _lobbyPlayers.remove(param1);
         }
         renderLobbyPlayers();
      }
      
      private function renderLobbyPlayers() : void
      {
         clearPlayers();
         var _loc1_:Array = _lobbyPlayers.getValues();
         if(_SafeStr_2288 != 0 && _SafeStr_2288 != 1)
         {
            _loc1_.sort(GameLobbyPlayerData._SafeStr_3765);
         }
         for each(var _loc2_ in _loc1_)
         {
            addLobbyPlayer(_loc2_);
         }
      }
      
      private function clearPlayers() : void
      {
         var _loc2_:IItemListWindow = null;
         var _loc1_:int = 1;
         while(true)
         {
            _loc2_ = _window.findChildByName("team" + _loc1_++ + "PlayersList") as IItemListWindow;
            if(_loc2_ == null)
            {
               break;
            }
            _loc2_.destroyListItems();
         }
      }
      
      private function addLobbyPlayer(param1:GameLobbyPlayerData) : void
      {
         HabboGamesCom.log("Add Lobby Player: " + [param1.name,param1.userId,param1.teamId]);
         var _loc4_:int = _lobbyPlayers.getKeys().indexOf(param1.userId) % 2 + 1;
         var _loc7_:IItemListWindow = _window.findChildByName("team" + _loc4_ + "PlayersList") as IItemListWindow;
         if(_loc7_ == null)
         {
            return;
         }
         var _loc6_:IItemListWindow = WindowUtils.createWindow("snowwar_lobby_player_team_" + _loc4_) as IItemListWindow;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc8_:_SafeCls_5986 = _loc6_.getListItemByName("playerImageContainer") as _SafeCls_5986;
         var _loc5_:_SafeCls_5986 = _loc6_.getListItemByName("playerDataContainer") as _SafeCls_5986;
         var _loc2_:_SafeCls_5986 = _loc6_.getListItemByName("playerScoreContainer") as _SafeCls_5986;
         WindowUtils.setElementImage(getElement(_loc8_,"playerImage"),getAvatarFigure(_loc4_,param1.figure,param1.gender));
         WindowUtils.setCaption(getElement(_loc5_,"playerName"),param1.name);
         WindowUtils.hideElement(_loc5_,"playerStats");
         WindowUtils.hideElement(_loc2_,"playerScore");
         WindowUtils.hideElement(_loc5_,"playerTotalStats");
         var _loc9_:_SafeCls_6139 = _loc5_.findChildByName("skillLevel") as _SafeCls_6139;
         if(_loc9_.bitmap)
         {
            _loc9_.bitmap.dispose();
         }
         _loc9_.bitmap = getSkillLevelImage(param1.skillLevel,_loc4_);
         var _loc3_:IRegionWindow = _loc5_.findChildByName("scoreTooltip") as IRegionWindow;
         _loc3_.toolTipCaption = param1.totalScore.toString() + "/" + param1.scoreToNextLevel.toString();
         _loc3_.visible = true;
         _loc7_.addListItem(_loc6_);
      }
      
      private function getSkillLevelImage(param1:int, param2:int) : BitmapData
      {
         var _loc6_:BitmapData = null;
         var _loc8_:int = 0;
         var _loc7_:Point = null;
         param1 = Math.min(param1,30);
         var _loc3_:BitmapData = _SafeStr_6568.assets.getAssetByName("star_empty").content as BitmapData;
         var _loc11_:BitmapData = _SafeStr_6568.assets.getAssetByName("star_filled_bronze").content as BitmapData;
         var _loc9_:BitmapData = _SafeStr_6568.assets.getAssetByName("star_filled_silver").content as BitmapData;
         var _loc10_:BitmapData = _SafeStr_6568.assets.getAssetByName("star_filled_gold").content as BitmapData;
         var _loc5_:int = param1 > 0 ? (param1 - 1) % 10 + 1 : 0;
         var _loc4_:BitmapData = new BitmapData(150,13,true,0);
         _loc8_ = 0;
         while(_loc8_ < 10)
         {
            _loc7_ = param2 == 1 ? new Point(_loc8_ * 15,0) : new Point((9 - _loc8_) * 15,0);
            _loc6_ = param1 > 20 ? (_loc5_-- > 0 ? _loc10_ : _loc3_) : (param1 > 10 ? (_loc5_-- > 0 ? _loc9_ : _loc3_) : (_loc5_-- > 0 ? _loc11_ : _loc3_));
            _loc4_.copyPixels(_loc6_,_loc6_.rect,_loc7_);
            _loc8_++;
         }
         return _loc4_;
      }
      
      public function updateGamesLeft() : void
      {
         var _loc4_:ITextWindow = null;
         var _loc1_:_SafeCls_5959 = null;
         var _loc3_:_SafeCls_5986 = _window.findChildByName("buttonsContainer") as _SafeCls_5986;
         var _loc2_:_SafeCls_5986 = _window.findChildByName("statusContainer") as _SafeCls_5986;
         if(_loc2_ && _loc3_)
         {
            _loc3_.visible = true;
            WindowUtils.setCaption(_loc2_.findChildByName("games_left"),_SafeStr_6568.freeGamesLeft.toString());
            _loc4_ = _loc2_.findChildByName("games_left_stroke") as ITextWindow;
            _loc1_ = _window.findChildByName("button_rematch");
            updateGettingMoreGamesOption();
            if(_SafeStr_6568.hasUnlimitedGames)
            {
               _loc1_.enable();
               _loc1_.color = 5622784;
               _loc2_.visible = false;
               return;
            }
            switch(_SafeStr_6568.freeGamesLeft - -1)
            {
               case 0:
                  _loc1_.enable();
                  _loc1_.color = 5622784;
                  _loc2_.visible = false;
                  break;
               case 1:
                  _loc4_.textColor = 16711680;
                  _loc1_.enable();
                  _loc1_.color = 5622784;
                  break;
               default:
                  _loc4_.textColor = 1079212;
                  _loc1_.enable();
                  _loc1_.color = 5622784;
            }
         }
      }
      
      private function onGetMore(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_10156 - 1)
         {
            case 0:
               _SafeStr_6568.openGetMoreGames("gameFramework.buyTokens.clicked.rematchView");
               break;
            default:
               onClose(true);
               _SafeStr_6568.openClubCenter("gameFramework.getVip.clicked.rematchView");
         }
      }
      
      private function hideChatInput() : void
      {
         _SafeStr_6568.roomUI.hideWidget("RWE_CHAT_INPUT_WIDGET");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_720 = "_-cX"
 * @identifier _SafeCls_823 = "_-tv"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6023 = "_-c17"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_233 = "_-F18"
 * @identifier _SafePkg_291 = "_-nj"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_3253 = "_-61G"
 * @identifier _SafeStr_3574 = "_-8r"
 * @identifier _SafeStr_3765 = "_-90"
 * @identifier _SafeStr_6568 = "_-Yr"
 * @identifier _SafeStr_7150 = "_-u1e"
 * @identifier _SafeStr_7577 = "_-92v"
 * @identifier _SafeStr_8033 = "_-Q1c"
 * @identifier _SafeStr_10156 = "_-B2E"
 * @identifier _SafeStr_10356 = "_-Vn"
 */
