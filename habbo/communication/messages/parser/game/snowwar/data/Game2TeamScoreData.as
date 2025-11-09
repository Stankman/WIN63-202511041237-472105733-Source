package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2TeamScoreData
   {
      
      private var _SafeStr_2618:int;
      
      private var _SafeStr_2844:int;
      
      private var _players:Array;
      
      public function Game2TeamScoreData(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_2844 = param1.readInteger();
         _SafeStr_2618 = param1.readInteger();
         _players = [];
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _players.push(new Game2TeamPlayerData(_SafeStr_2844,param1));
            _loc3_++;
         }
      }
      
      public function get score() : int
      {
         return _SafeStr_2618;
      }
      
      public function get teamReference() : int
      {
         return _SafeStr_2844;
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
 * @identifier _SafeStr_2618 = "_-G1Y"
 * @identifier _SafeStr_2844 = "_-g1j"
 */
