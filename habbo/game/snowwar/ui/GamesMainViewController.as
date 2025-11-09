package com.sulake.habbo.game.snowwar.ui
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.SnowWarAnimatedWindowElement;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GamesMainViewController implements _SafeCls_47
   {
      
      private static const INSTRUCTION_FRAME_LENGTH:int = 1000;
      
      private static const INSTRUCTION_ASSETS:Array = ["move_","throw_1_","throw_2_","throw_3_","balls_"];
      
      private static const INSTRUCTION_FRAME_COUNTS:Array = [4,4,5,5,5];
      
      private var _SafeStr_6568:SnowWarEngine;
      
      private var _SafeStr_6901:_SafeCls_5986;
      
      private var _SafeStr_6552:_SafeCls_5986;
      
      private var _SafeStr_6734:GameLobbyWindowCtrl;
      
      private var _SafeStr_2472:Boolean;
      
      private var _SafeStr_7477:SnowWarAnimatedWindowElement;
      
      private var _SafeStr_7410:Timer;
      
      private var _SafeStr_6881:int = 0;
      
      private var _SafeStr_6798:int = 0;
      
      public function GamesMainViewController(param1:SnowWarEngine)
      {
         super();
         _SafeStr_6568 = param1;
      }
      
      public function get gameEngine() : SnowWarEngine
      {
         return _SafeStr_6568;
      }
      
      public function get rootWindow() : _SafeCls_5986
      {
         return _SafeStr_6901;
      }
      
      public function get lobbyView() : GameLobbyWindowCtrl
      {
         return _SafeStr_6734;
      }
      
      public function toggleVisibility() : void
      {
         if(_SafeStr_6901)
         {
            _SafeStr_6901.visible = !rootWindow.visible;
         }
         else
         {
            openMainWindow(true);
         }
      }
      
      private function createWindow() : void
      {
         _SafeStr_6901 = WindowUtils.createWindow("games_main",1) as _SafeCls_5986;
         _SafeStr_6901.findChildByTag("close").addEventListener("WME_CLICK",onClose);
         _SafeStr_6901.visible = true;
         _SafeStr_6901.center();
         _SafeStr_6552 = _SafeStr_6901.findChildByName("quick_play_container") as _SafeCls_5986;
         _SafeStr_6552.findChildByName("play.button").addEventListener("WME_CLICK",onPlay);
         _SafeStr_6552.visible = false;
         _SafeStr_6552.findChildByName("instructions_link").addEventListener("WME_CLICK",onInstructions);
         _SafeStr_6552.findChildByName("leaderboard_link").addEventListener("WME_CLICK",onLeaderboard);
         _SafeStr_6552.findChildByName("instructions_back").addEventListener("WME_CLICK",onBack);
         _SafeStr_6552.findChildByName("instructions_next").addEventListener("WME_CLICK",onNext);
         _SafeStr_6552.findChildByName("instructions_prev").addEventListener("WME_CLICK",onPrevious);
         _SafeStr_6552.findChildByName("games_vip_region").addEventListener("WME_CLICK",onOpenClubCenter);
         _SafeStr_6552.procedure = windowEventProc;
         _SafeStr_6552.findChildByName("leaderboard_link").visible = _SafeStr_6568.config.getBoolean("games.highscores.enabled");
         var _loc2_:IItemListWindow = _SafeStr_6552.findChildByName("page_list") as IItemListWindow;
         var _loc1_:int = 0;
         while(0 < _loc2_.numListItems)
         {
            _loc2_.getListItemAt(0).addEventListener("WME_CLICK",onSelectPage);
            _loc1_++;
         }
         _SafeStr_2472 = false;
         updateGameStartingStatus();
      }
      
      private function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_OVER" || param1.type == "WME_OUT")
         {
            switch(param2.name)
            {
               case "btn_more_games_10":
                  WindowUtils.setElementImage(param2,getBitmap("btn_more_games_10" + (param1.type == "WME_OVER" ? "_hi" : "")));
                  break;
               case "btn_more_games_100":
                  WindowUtils.setElementImage(param2,getBitmap("btn_more_games_100" + (param1.type == "WME_OVER" ? "_hi" : "")));
                  break;
               case "btn_more_games_300":
                  WindowUtils.setElementImage(param2,getBitmap("btn_more_games_300" + (param1.type == "WME_OVER" ? "_hi" : "")));
            }
         }
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "btn_more_games_10":
                  _SafeStr_6568.catalog.buySnowWarTokensOffer("GET_SNOWWAR_TOKENS");
                  _SafeStr_6568.logGameEvent("gameFramework.buyTokens.clicked.frontView");
                  break;
               case "btn_more_games_100":
                  _SafeStr_6568.catalog.buySnowWarTokensOffer("GET_SNOWWAR_TOKENS2");
                  _SafeStr_6568.logGameEvent("gameFramework.buyTokens.clicked.frontView");
                  break;
               case "btn_more_games_300":
                  _SafeStr_6568.catalog.buySnowWarTokensOffer("GET_SNOWWAR_TOKENS3");
                  _SafeStr_6568.logGameEvent("gameFramework.buyTokens.clicked.frontView");
            }
         }
      }
      
      public function close(param1:Boolean) : void
      {
         if(_SafeStr_6734 && _SafeStr_6734.visible)
         {
            _SafeStr_6734.onClose(param1);
         }
         disposeViews();
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         close(true);
      }
      
      private function onPlay(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6568.freeGamesLeft != 0)
         {
            _SafeStr_6568.startQuickServerGame();
         }
         else
         {
            _SafeStr_6568.openGetMoreGames("gameFramework.onPlay.clicked.frontView");
         }
      }
      
      private function updateGettingMoreGamesOption() : void
      {
         var _loc1_:_SafeCls_5959 = _SafeStr_6552.findChildByName("play.button");
         if(_SafeStr_6568.freeGamesLeft == 0)
         {
            _loc1_.visible = false;
         }
         else
         {
            _loc1_.visible = true;
         }
      }
      
      private function onInstructions(param1:WindowMouseEvent) : void
      {
         showInstructions(true);
      }
      
      private function onLeaderboard(param1:WindowMouseEvent) : void
      {
         _SafeStr_6568.showLeaderboard();
      }
      
      private function onBack(param1:WindowMouseEvent) : void
      {
         showInstructions(false);
      }
      
      private function onNext(param1:WindowMouseEvent) : void
      {
         _SafeStr_6798 = _SafeStr_6798 + 1;
         _SafeStr_6798 %= INSTRUCTION_ASSETS.length;
         showInstructions(true);
      }
      
      private function onPrevious(param1:WindowMouseEvent) : void
      {
         _SafeStr_6798 = _SafeStr_6798 - 1 + INSTRUCTION_ASSETS.length;
         _SafeStr_6798 %= INSTRUCTION_ASSETS.length;
         showInstructions(true);
      }
      
      private function onSelectPage(param1:WindowMouseEvent) : void
      {
         _SafeStr_6798 = parseInt(param1.window.name.replace("page_",""));
         showInstructions(true);
      }
      
      private function showInstructions(param1:Boolean) : void
      {
         _SafeStr_6552.findChildByName("teaser_container").visible = !param1;
         _SafeStr_6552.findChildByName("instructions_container").visible = param1;
         if(_SafeStr_7477)
         {
            _SafeStr_7477.dispose();
            _SafeStr_7477 = null;
         }
         if(!param1)
         {
            return;
         }
         var _loc4_:_SafeCls_6139 = _SafeStr_6552.findChildByName("instructions_image") as _SafeCls_6139;
         var _loc6_:String = INSTRUCTION_ASSETS[_SafeStr_6798];
         var _loc2_:int = int(INSTRUCTION_FRAME_COUNTS[_SafeStr_6798]);
         _SafeStr_7477 = new SnowWarAnimatedWindowElement(_SafeStr_6568.assets,_loc4_,_loc6_,_loc2_,1000);
         _SafeStr_6552.findChildByName("instruction_text").caption = "${snowwar.instructions." + (_SafeStr_6798 + 1) + "}";
         var _loc5_:IItemListWindow = _SafeStr_6552.findChildByName("page_list") as IItemListWindow;
         var _loc3_:int = 0;
         while(0 < _loc5_.numListItems)
         {
            var _loc7_:_SafeCls_5986 = _loc5_.getListItemAt(0) as _SafeCls_5986;
            _loc6_ = 0 <= _SafeStr_6798 ? "pagination_ball_hilite" : "pagination_ball";
            WindowUtils.setElementImage(null.getChildAt(0),getBitmap(_loc6_));
            _loc3_++;
         }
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
      
      private function onOpenClubCenter(param1:WindowMouseEvent) : void
      {
         _SafeStr_6568.openClubCenter("gameFramework.getVip.clicked.frontView");
      }
      
      public function openMainWindow(param1:Boolean) : void
      {
         if(!_SafeStr_6901 && param1)
         {
            createWindow();
         }
         else if(!rootWindow && !param1)
         {
            return;
         }
         if(_SafeStr_6734)
         {
            _SafeStr_6734.visible = false;
         }
         _SafeStr_6552.visible = true;
      }
      
      public function openGameLobbyWindow(param1:String, param2:int, param3:int) : void
      {
         if(!_SafeStr_6901)
         {
            createWindow();
         }
         if(!_SafeStr_6734)
         {
            _SafeStr_6734 = new GameLobbyWindowCtrl(this,param1,param2,param3);
         }
         else
         {
            _SafeStr_6734.levelName = param1;
            _SafeStr_6734.numberOfTeams = param2;
            _SafeStr_6734.maxNumberOfPlayers = param3;
            _SafeStr_6734.clearPlayerList();
         }
         _SafeStr_6552.visible = false;
         _SafeStr_6734.visible = true;
      }
      
      public function dispose() : void
      {
         if(!_SafeStr_2472)
         {
            disposeViews();
            _SafeStr_2472 = true;
            disposeCounter();
         }
      }
      
      private function disposeViews() : void
      {
         if(_SafeStr_7477)
         {
            _SafeStr_7477.dispose();
            _SafeStr_7477 = null;
         }
         if(_SafeStr_6734)
         {
            _SafeStr_6734.dispose();
            _SafeStr_6734 = null;
         }
         if(_SafeStr_6552)
         {
            _SafeStr_6552.dispose();
            _SafeStr_6552 = null;
         }
         if(_SafeStr_6901)
         {
            _SafeStr_6901.dispose();
            _SafeStr_6901 = null;
         }
      }
      
      private function disposeCounter() : void
      {
         if(_SafeStr_7410)
         {
            _SafeStr_7410.removeEventListener("timer",onTick);
            _SafeStr_7410.stop();
            _SafeStr_7410 = null;
         }
         _SafeStr_6881 = NaN;
      }
      
      public function get gameLobbyWindowActive() : Boolean
      {
         return _SafeStr_6734 && _SafeStr_6734.visible;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function updateGameStartingStatus() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         var _loc3_:ITextWindow = null;
         var _loc2_:_SafeCls_5959 = null;
         if(_SafeStr_6552 && _SafeStr_6552.visible)
         {
            WindowUtils.setCaption(_SafeStr_6552.findChildByName("games_left"),_SafeStr_6568.freeGamesLeft.toString());
            _loc1_ = _SafeStr_6552.findChildByName("games_left_region") as _SafeCls_5986;
            _loc3_ = _SafeStr_6552.findChildByName("games_left_stroke") as ITextWindow;
            _loc2_ = _SafeStr_6552.findChildByName("play.button");
            _loc2_.visible = true;
            updateGettingMoreGamesOption();
            if(checkGameAmountStatus(_loc1_,_loc3_,_loc2_))
            {
               checkBlockStatus(_loc2_);
            }
         }
      }
      
      private function checkGameAmountStatus(param1:_SafeCls_5986, param2:ITextWindow, param3:_SafeCls_5959) : Boolean
      {
         if(_SafeStr_6568.hasUnlimitedGames)
         {
            param1.visible = false;
            return true;
         }
         param1.visible = true;
         var _loc4_:_SafeCls_5959 = ITextWindow(_SafeStr_6552.findChildByName("play_text"));
         param3.color = 5622784;
         switch(_SafeStr_6568.freeGamesLeft - -1)
         {
            case 0:
               param1.visible = false;
               WindowUtils.setCaption(_loc4_,"${snowwar.play}");
               return true;
            case 1:
               param1.visible = true;
               param2.textColor = 16711680;
               WindowUtils.setCaption(_loc4_,"${catalog.vip.buy.title}");
               return false;
            default:
               param1.visible = true;
               param2.textColor = 1079212;
               WindowUtils.setCaption(_loc4_,"${snowwar.play}");
               return true;
         }
      }
      
      private function checkBlockStatus(param1:_SafeCls_5959) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_5959 = ITextWindow(_SafeStr_6552.findChildByName("play_text"));
         if(_SafeStr_6881 > 0)
         {
            param1.disable();
            param1.color = 13421772;
            _loc3_ = Math.floor(_SafeStr_6881 / 60);
            _loc2_ = _SafeStr_6881 % 60;
            _loc4_.caption = _loc3_ + ":" + (_loc2_ < 10 ? "0" + _loc2_ : _loc2_);
         }
         else if(_SafeStr_6881 <= 0)
         {
            param1.enable();
            param1.color = 5622784;
            WindowUtils.setCaption(_loc4_,"${snowwar.play}");
         }
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(_SafeStr_6881 && _SafeStr_6881 > 0)
         {
            _SafeStr_6881 = _SafeStr_6881 - 1;
            HabboGamesCom.log("on block tick " + _SafeStr_6881);
            updateGameStartingStatus();
         }
         if(_SafeStr_6881 <= 0)
         {
            updateGameStartingStatus();
            disposeCounter();
         }
      }
      
      public function changeBlockStatus(param1:int) : void
      {
         if(param1 > 0)
         {
            _SafeStr_6881 = param1;
            if(!_SafeStr_7410)
            {
               _SafeStr_7410 = new Timer(1000,_SafeStr_6881);
               _SafeStr_7410.addEventListener("timer",onTick);
               _SafeStr_7410.start();
            }
         }
         updateGameStartingStatus();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6552 = "_-wO"
 * @identifier _SafeStr_6568 = "_-Yr"
 * @identifier _SafeStr_6734 = "_-hA"
 * @identifier _SafeStr_6798 = "_-51z"
 * @identifier _SafeStr_6881 = "_-pI"
 * @identifier _SafeStr_6901 = "_-dC"
 * @identifier _SafeStr_7410 = "_-a1v"
 * @identifier _SafeStr_7477 = "_-ya"
 */
