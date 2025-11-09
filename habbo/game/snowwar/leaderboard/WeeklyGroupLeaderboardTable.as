package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_251.Game2GetWeeklyGroupLeaderboardComposer;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   
   public class WeeklyGroupLeaderboardTable extends TotalGroupLeaderboardTable
   {
      
      private var _offset:int = 0;
      
      private var _maxOffset:int = 0;
      
      public function WeeklyGroupLeaderboardTable(param1:SnowWarEngine)
      {
         super(param1);
      }
      
      public function get offset() : int
      {
         return _offset;
      }
      
      public function set offset(param1:int) : void
      {
         if(param1 >= 0 && param1 <= _maxOffset)
         {
            _offset = param1;
         }
      }
      
      public function get maxOffset() : int
      {
         return _maxOffset;
      }
      
      public function set maxOffset(param1:int) : void
      {
         _maxOffset = param1;
      }
      
      override protected function getMessageComposer(param1:int, param2:int, param3:int) : IMessageComposer
      {
         return new Game2GetWeeklyGroupLeaderboardComposer(param1,_offset,param2,param3,_SafeStr_6700,_SafeStr_7265);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_251 = "_-G1S"
 * @identifier _SafeStr_6700 = "_-f5"
 * @identifier _SafeStr_7265 = "_-FE"
 */
