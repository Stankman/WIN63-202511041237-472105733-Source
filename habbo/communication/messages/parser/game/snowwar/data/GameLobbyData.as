package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class GameLobbyData
   {
      
      private var _SafeStr_3471:int;
      
      private var _levelName:String;
      
      private var _SafeStr_2536:int;
      
      private var _SafeStr_2539:int;
      
      private var _numberOfTeams:int;
      
      private var _SafeStr_3292:int;
      
      private var _SafeStr_3236:String;
      
      private var _SafeStr_3197:int;
      
      private var _players:Array = [];
      
      public function GameLobbyData(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_3471 = param1.readInteger();
         _levelName = param1.readString();
         _SafeStr_2536 = param1.readInteger();
         _SafeStr_2539 = param1.readInteger();
         _numberOfTeams = param1.readInteger();
         _SafeStr_3292 = param1.readInteger();
         _SafeStr_3236 = param1.readString();
         _SafeStr_3197 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _players.push(new GameLobbyPlayerData(param1));
            _loc3_++;
         }
      }
      
      public function get gameId() : int
      {
         return _SafeStr_3471;
      }
      
      public function get gameType() : int
      {
         return _SafeStr_2536;
      }
      
      public function get fieldType() : int
      {
         return _SafeStr_2539;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      public function get maximumPlayers() : int
      {
         return _SafeStr_3292;
      }
      
      public function get owningPlayerName() : String
      {
         return _SafeStr_3236;
      }
      
      public function get levelEntryId() : int
      {
         return _SafeStr_3197;
      }
      
      public function get players() : Array
      {
         return _players;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2536 = "_-UY"
 * @identifier _SafeStr_2539 = "_-fY"
 * @identifier _SafeStr_3197 = "_-82T"
 * @identifier _SafeStr_3236 = "_-L18"
 * @identifier _SafeStr_3292 = "_-Do"
 * @identifier _SafeStr_3471 = "_-91B"
 */
