package com.sulake.habbo.game.snowwar.ui
{
   import _SafePkg_233._SafeCls_823;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyPlayerData;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.SnowWarAnimatedWindowElement;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import com.sulake.habbo.localization._SafeCls_52;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class GameLobbyWindowCtrl implements _SafeCls_47, _SafeCls_4502
   {
      
      private var _SafeStr_6663:GamesMainViewController;
      
      private var _SafeStr_6568:SnowWarEngine;
      
      private var _levelName:String;
      
      private var _numberOfTeams:int;
      
      private var _numberOfPlayers:int;
      
      private var _maxNumberOfPlayers:int;
      
      private var _SafeStr_6834:_SafeCls_5986;
      
      private var _SafeStr_7577:Timer;
      
      private var _SafeStr_3574:int = -1;
      
      private var _SafeStr_7741:int = -1;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_7423:_SafeCls_58;
      
      private var _SafeStr_7154:_SafeCls_58;
      
      public function GameLobbyWindowCtrl(param1:GamesMainViewController, param2:String, param3:int, param4:int)
      {
         super();
         _SafeStr_6663 = param1;
         _SafeStr_6568 = param1.gameEngine;
         _SafeStr_7423 = new _SafeCls_58();
         _SafeStr_7154 = new _SafeCls_58();
         _levelName = param2;
         _numberOfTeams = param3;
         _numberOfPlayers = numberOfPlayers;
         _maxNumberOfPlayers = param4;
      }
      
      private function createLobbyView() : void
      {
         _SafeStr_6834 = _SafeStr_6663.rootWindow.findChildByName("snowwar_lobby_cont") as _SafeCls_5986;
         _SafeStr_6834.center();
         _SafeStr_6834.findChildByName("cancel_link_region").procedure = onCancel;
         var _loc2_:IItemGridWindow = _SafeStr_6834.findChildByName("players_grid") as IItemGridWindow;
         var _loc4_:_SafeCls_5986 = WindowUtils.createWindow("snowwar_lobby_player") as _SafeCls_5986;
         var _loc3_:int = 0;
         while(0 < _maxNumberOfPlayers)
         {
            _loc2_.addGridItem(_loc4_.clone());
            _loc3_++;
         }
         _loc4_.dispose();
         _SafeStr_6834.visible = false;
      }
      
      private function createWindow(param1:String) : _SafeCls_5986
      {
         var _loc2_:XmlAsset = _SafeStr_6568.assets.getAssetByName(param1) as XmlAsset;
         return _SafeStr_6568.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
      }
      
      private function onCancel(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         onClose(true);
         if(!_SafeStr_6568.gameCenterEnabled)
         {
            _SafeStr_6663.openMainWindow(true);
         }
         else
         {
            _SafeStr_6663.close(true);
         }
      }
      
      public function onClose(param1:Boolean) : void
      {
         if(param1)
         {
            _SafeStr_6568.communication.connection.send(new _SafeCls_823());
         }
         disposeCountdownTimer();
         _SafeStr_7741 = -1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(!_SafeStr_6834)
         {
            createLobbyView();
         }
         _SafeStr_6834.visible = param1;
      }
      
      public function get visible() : Boolean
      {
         if(_SafeStr_6834)
         {
            return _SafeStr_6834.visible;
         }
         return false;
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
         if(_SafeStr_7154)
         {
            for each(var _loc1_ in _SafeStr_7154)
            {
               _loc1_.dispose();
            }
            _SafeStr_7154.dispose();
            _SafeStr_7154 = null;
         }
         if(_SafeStr_6834 != null)
         {
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
         }
         disposeCountdownTimer();
         if(_SafeStr_7423)
         {
            _SafeStr_7423.dispose();
            _SafeStr_7423 = null;
         }
         _SafeStr_7741 = -1;
      }
      
      private function disposeCountdownTimer() : void
      {
         if(_SafeStr_7577 != null)
         {
            _SafeStr_7577.removeEventListener("timer",onTick);
            _SafeStr_7577.stop();
            _SafeStr_7577 = null;
         }
         _SafeStr_3574 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function playerLeft(param1:int) : void
      {
         _SafeStr_7423.remove(param1);
         updateDialog(true);
      }
      
      public function playerJoined(param1:GameLobbyPlayerData) : void
      {
         if(param1)
         {
            _SafeStr_7423.add(param1.userId,param1);
            updateDialog(true,param1.figure);
         }
      }
      
      public function clearPlayerList() : void
      {
         _SafeStr_7423.reset();
      }
      
      public function startCountdown(param1:int) : void
      {
         disposeCountdownTimer();
         _SafeStr_3574 = param1;
         _SafeStr_7577 = new Timer(1000,param1);
         _SafeStr_7577.addEventListener("timer",onTick);
         _SafeStr_7577.start();
         updateDialog(false);
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         if(_SafeStr_3574 && _SafeStr_3574 > 0)
         {
            _SafeStr_3574 = _SafeStr_3574 - 1;
            HabboGamesCom.log("on tick " + _SafeStr_3574);
            updateDialog(false);
         }
      }
      
      public function stopCountdown() : void
      {
         disposeCountdownTimer();
         updateDialog(false);
      }
      
      public function set queuePosition(param1:int) : void
      {
         _SafeStr_7741 = param1;
      }
      
      private function updateDialog(param1:Boolean, param2:String = null) : void
      {
         var _loc16_:String = null;
         var _loc13_:* = null;
         var _loc9_:IRegionWindow = null;
         var _loc8_:_SafeCls_6139 = null;
         var _loc15_:SnowWarAnimatedWindowElement = null;
         var _loc10_:_SafeCls_5991 = null;
         var _loc4_:BitmapData = null;
         var _loc6_:Point = null;
         var _loc14_:_SafeCls_5959 = _SafeStr_6834.findChildByName("wait_text") as ITextWindow;
         var _loc5_:_SafeCls_5959 = _SafeStr_6834.findChildByName("wait_text_stroke") as ITextWindow;
         var _loc3_:_SafeCls_52 = _SafeStr_6568.localization;
         if(_SafeStr_3574 >= 0)
         {
            _loc16_ = "snowwar.lobby_game_start_countdown";
            _loc3_.registerParameter(_loc16_,"seconds",String(_SafeStr_3574));
            _loc13_ = _loc16_ + " " + "%seconds%" + " " + _SafeStr_3574;
         }
         else if(_SafeStr_7741 >= 0)
         {
            _loc16_ = "snowwar.lobby_arena_queue_position";
            _loc3_.registerParameter(_loc16_,"position",String(_SafeStr_7741));
            _loc13_ = _loc16_ + " " + "%position%" + " " + _SafeStr_7741;
         }
         else
         {
            _loc13_ = _loc16_ = "snowwar.lobby_waiting_for_more_players";
         }
         var _loc11_:String = _loc3_.getLocalization(_loc16_);
         if(_loc11_)
         {
            _loc14_.caption = _loc11_;
            _loc5_.caption = _loc11_;
         }
         else
         {
            _loc14_.caption = _loc13_;
            _loc5_.caption = _loc13_;
         }
         var _loc7_:int = 0;
         var _loc12_:IItemGridWindow = _SafeStr_6834.findChildByName("players_grid") as IItemGridWindow;
         if(param1)
         {
            for each(var _loc17_ in _SafeStr_7423.getValues())
            {
               _loc10_ = null;
               if(_loc17_.figure == param2 || !param2)
               {
                  _loc10_ = _SafeStr_6568.avatarManager.createAvatarImage(_loc17_.figure,"h",_loc17_.gender,this);
               }
               if(_loc10_)
               {
                  _loc10_.setDirection("head",2);
                  _loc4_ = _loc10_.getCroppedImage("head");
                  _loc9_ = _loc12_.getGridItemAt(_loc7_) as IRegionWindow;
                  if(_loc9_)
                  {
                     _loc9_.toolTipCaption = _loc17_.name;
                     _loc9_.mouseThreshold = 0;
                     _loc8_ = _loc9_.findChildByName("image") as _SafeCls_6139;
                     _loc15_ = _SafeStr_7154.remove(_loc8_);
                     if(_loc15_)
                     {
                        _loc15_.dispose();
                     }
                     if(_loc8_.bitmap)
                     {
                        _loc8_.bitmap.dispose();
                     }
                     _loc8_.bitmap = new BitmapData(_loc8_.width,_loc8_.height,true,0);
                     _loc6_ = new Point((_loc8_.width - _loc4_.width) / 2,(_loc8_.height - _loc4_.height) / 2);
                     _loc8_.bitmap.copyPixels(_loc4_,_loc4_.rect,_loc6_);
                  }
                  _loc4_.dispose();
                  _loc10_.dispose();
               }
               _loc7_++;
            }
            while(_loc7_ < maxNumberOfPlayers)
            {
               _loc9_ = _loc12_.getGridItemAt(_loc7_) as IRegionWindow;
               _loc8_ = _loc9_.findChildByName("image") as _SafeCls_6139;
               if(!_SafeStr_7154.hasKey(_loc8_))
               {
                  _loc15_ = new SnowWarAnimatedWindowElement(_SafeStr_6568.assets,_loc8_,"load_",8);
                  _SafeStr_7154.add(_loc8_,_loc15_);
               }
               _loc7_++;
            }
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         updateDialog(true,param1);
      }
      
      public function get levelName() : String
      {
         return _levelName;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      public function get numberOfPlayers() : int
      {
         return _numberOfPlayers;
      }
      
      public function get maxNumberOfPlayers() : int
      {
         return _maxNumberOfPlayers;
      }
      
      public function set levelName(param1:String) : void
      {
         _levelName = param1;
      }
      
      public function set maxNumberOfPlayers(param1:int) : void
      {
         _maxNumberOfPlayers = param1;
      }
      
      public function set numberOfTeams(param1:int) : void
      {
         _numberOfTeams = param1;
      }
      
      public function set numberOfPlayers(param1:int) : void
      {
         _numberOfPlayers = param1;
      }
      
      public function set counter(param1:int) : void
      {
         _SafeStr_3574 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_823 = "_-tv"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_233 = "_-F18"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_3574 = "_-8r"
 * @identifier _SafeStr_6568 = "_-Yr"
 * @identifier _SafeStr_6663 = "_-2f"
 * @identifier _SafeStr_6834 = "_-81D"
 * @identifier _SafeStr_7154 = "_-RZ"
 * @identifier _SafeStr_7423 = "_-31o"
 * @identifier _SafeStr_7577 = "_-92v"
 * @identifier _SafeStr_7741 = "_-LU"
 */
