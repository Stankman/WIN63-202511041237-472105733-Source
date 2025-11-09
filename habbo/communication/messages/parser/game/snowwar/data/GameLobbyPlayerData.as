package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class GameLobbyPlayerData
   {
      
      public static var _SafeStr_3805:Function = comparePlayersByTotalScore;
      
      public static var _SafeStr_3765:Function = comparePlayersBySkillLevel;
      
      private var _SafeStr_2533:int;
      
      private var _name:String;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_2984:int;
      
      private var _SafeStr_3485:int;
      
      private var _SafeStr_3679:int;
      
      private var _SafeStr_3162:int;
      
      public function GameLobbyPlayerData(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_2533 = param1.readInteger();
         _name = param1.readString();
         _SafeStr_2519 = param1.readString();
         _SafeStr_2253 = param1.readString();
         _SafeStr_2984 = param1.readInteger();
         _SafeStr_3485 = param1.readInteger();
         _SafeStr_3679 = param1.readInteger();
         _SafeStr_3162 = param1.readInteger();
      }
      
      private static function comparePlayersByTotalScore(param1:GameLobbyPlayerData, param2:GameLobbyPlayerData) : Number
      {
         var _loc3_:int = param1.totalScore;
         var _loc4_:int = param2.totalScore;
         if(_loc3_ < _loc4_)
         {
            return 1;
         }
         if(_loc3_ == _loc4_)
         {
            return 0;
         }
         return -1;
      }
      
      private static function comparePlayersBySkillLevel(param1:GameLobbyPlayerData, param2:GameLobbyPlayerData) : Number
      {
         var _loc4_:int = param1.skillLevel;
         var _loc3_:int = param2.skillLevel;
         if(_loc4_ < _loc3_)
         {
            return 1;
         }
         if(_loc4_ == _loc3_)
         {
            return 0;
         }
         return -1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get teamId() : int
      {
         return _SafeStr_2984;
      }
      
      public function get skillLevel() : int
      {
         return _SafeStr_3485;
      }
      
      public function get totalScore() : int
      {
         return _SafeStr_3679;
      }
      
      public function get scoreToNextLevel() : int
      {
         return _SafeStr_3162;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2984 = "_-s1U"
 * @identifier _SafeStr_3162 = "_-01G"
 * @identifier _SafeStr_3485 = "_-RG"
 * @identifier _SafeStr_3679 = "_-y3"
 * @identifier _SafeStr_3765 = "_-90"
 * @identifier _SafeStr_3805 = "_-zH"
 */
