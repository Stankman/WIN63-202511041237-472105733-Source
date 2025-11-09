package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_251.Game2GetTotalGroupLeaderboardComposer;
   import _SafePkg_1460._SafeCls_2053;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   
   public class TotalGroupLeaderboardTable extends LeaderboardTable
   {
      
      private var _ownEntry:_SafeCls_2053;
      
      public function TotalGroupLeaderboardTable(param1:SnowWarEngine)
      {
         super(param1);
         _SafeStr_6700 -= 1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _ownEntry = null;
      }
      
      override public function addGroupEntries(param1:Array, param2:int, param3:int) : void
      {
         if(param3 > 0)
         {
            _ownEntry = param1.pop();
         }
         super.addGroupEntries(param1,param2,param3);
      }
      
      override public function getVisibleEntries() : Array
      {
         var _loc1_:Array = super.getVisibleEntries();
         if(_ownEntry)
         {
            _loc1_.push(_ownEntry);
         }
         return _loc1_;
      }
      
      override protected function getMessageComposer(param1:int, param2:int, param3:int) : IMessageComposer
      {
         return new Game2GetTotalGroupLeaderboardComposer(param1,param2,param3,_SafeStr_6700,_SafeStr_7265);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2053 = "_-71a"
 * @identifier _SafePkg_251 = "_-G1S"
 * @identifier _SafePkg_1460 = "_-KJ"
 * @identifier _SafeStr_6700 = "_-f5"
 * @identifier _SafeStr_7265 = "_-FE"
 */
