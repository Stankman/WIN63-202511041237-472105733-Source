package com.sulake.habbo.game.snowwar
{
   import com.sulake.habbo.game.snowwar.arena.SynchronizedGameArena;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6244;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6193;
   
   public class _SafeCls_6245 implements _SafeCls_6244
   {
      
      private var _SafeStr_6616:SynchronizedGameArena;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function _SafeCls_6245()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
         _SafeStr_6616 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function set gameArena(param1:SynchronizedGameArena) : void
      {
         _SafeStr_6616 = param1;
      }
      
      public function getPulseInterval() : int
      {
         return 50;
      }
      
      public function getNumberOfSubTurns() : int
      {
         return 3;
      }
      
      public function createGameStage() : _SafeCls_6193
      {
         return new _SafeCls_6195();
      }
      
      public function pulse() : void
      {
      }
      
      public function isDeathMatch() : Boolean
      {
         return _SafeStr_6616.numberOfTeams == 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6193 = "_-VN"
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafeCls_6244 = "_-61E"
 * @identifier _SafeCls_6245 = "_-Y11"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6616 = "_-qL"
 */
