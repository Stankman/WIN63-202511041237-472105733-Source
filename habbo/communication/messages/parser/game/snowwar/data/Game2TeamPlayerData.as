package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2TeamPlayerData
   {
      
      private var _SafeStr_2533:int;
      
      private var _userName:String;
      
      private var _SafeStr_2618:int;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_3667:Game2PlayerStatsData;
      
      private var _SafeStr_2984:int;
      
      private var _SafeStr_2606:Boolean;
      
      public function Game2TeamPlayerData(param1:int, param2:IMessageDataWrapper)
      {
         super();
         _SafeStr_2984 = param1;
         _userName = param2.readString();
         _SafeStr_2533 = param2.readInteger();
         _SafeStr_2519 = param2.readString();
         _SafeStr_2253 = param2.readString();
         _SafeStr_2618 = param2.readInteger();
         _SafeStr_3667 = new Game2PlayerStatsData(param2);
         _SafeStr_2606 = false;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get score() : int
      {
         return _SafeStr_2618;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get playerStats() : Game2PlayerStatsData
      {
         return _SafeStr_3667;
      }
      
      public function get teamId() : int
      {
         return _SafeStr_2984;
      }
      
      public function get willRejoin() : Boolean
      {
         return _SafeStr_2606;
      }
      
      public function set willRejoin(param1:Boolean) : void
      {
         _SafeStr_2606 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2606 = "_-713"
 * @identifier _SafeStr_2618 = "_-G1Y"
 * @identifier _SafeStr_2984 = "_-s1U"
 * @identifier _SafeStr_3667 = "_-A2W"
 */
