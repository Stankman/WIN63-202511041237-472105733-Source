package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2PlayerStatsData
   {
      
      private var _SafeStr_2618:int;
      
      private var _SafeStr_3653:int;
      
      private var _SafeStr_3410:int;
      
      private var _SafeStr_3720:int;
      
      private var _SafeStr_3524:int;
      
      private var _SafeStr_3082:int;
      
      private var _SafeStr_3439:int;
      
      private var _SafeStr_3605:int;
      
      private var _SafeStr_3678:int;
      
      private var _SafeStr_3290:int;
      
      public function Game2PlayerStatsData(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_2618 = param1.readInteger();
         _SafeStr_3653 = param1.readInteger();
         _SafeStr_3410 = param1.readInteger();
         _SafeStr_3720 = param1.readInteger();
         _SafeStr_3524 = param1.readInteger();
         _SafeStr_3082 = param1.readInteger();
         _SafeStr_3439 = param1.readInteger();
         _SafeStr_3605 = param1.readInteger();
         _SafeStr_3678 = param1.readInteger();
         _SafeStr_3290 = param1.readInteger();
      }
      
      public function get score() : int
      {
         return _SafeStr_2618;
      }
      
      public function get kills() : int
      {
         return _SafeStr_3653;
      }
      
      public function get deaths() : int
      {
         return _SafeStr_3410;
      }
      
      public function get snowballHits() : int
      {
         return _SafeStr_3720;
      }
      
      public function get snowballHitsTaken() : int
      {
         return _SafeStr_3524;
      }
      
      public function get snowballsThrown() : int
      {
         return _SafeStr_3082;
      }
      
      public function get snowballsCreated() : int
      {
         return _SafeStr_3439;
      }
      
      public function get snowballsFromMachine() : int
      {
         return _SafeStr_3605;
      }
      
      public function get friendlyHits() : int
      {
         return _SafeStr_3678;
      }
      
      public function get friendlyKills() : int
      {
         return _SafeStr_3290;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2618 = "_-G1Y"
 * @identifier _SafeStr_3082 = "_-yT"
 * @identifier _SafeStr_3290 = "_-kv"
 * @identifier _SafeStr_3410 = "_-L2R"
 * @identifier _SafeStr_3439 = "_-K2J"
 * @identifier _SafeStr_3524 = "_-4l"
 * @identifier _SafeStr_3605 = "_-81T"
 * @identifier _SafeStr_3653 = "_-Wu"
 * @identifier _SafeStr_3678 = "_-u7"
 * @identifier _SafeStr_3720 = "_-R6"
 */
