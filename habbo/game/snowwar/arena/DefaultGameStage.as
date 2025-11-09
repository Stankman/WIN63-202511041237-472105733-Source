package com.sulake.habbo.game.snowwar.arena
{
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLevelData;
   
   public class DefaultGameStage implements _SafeCls_6193
   {
      
      protected var _SafeStr_6616:SynchronizedGameArena;
      
      protected var _SafeStr_3461:GameLevelData;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function DefaultGameStage()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
         _SafeStr_6616 = null;
         _SafeStr_3461 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function initialize(param1:SynchronizedGameArena, param2:GameLevelData) : void
      {
         _SafeStr_6616 = param1;
         _SafeStr_3461 = param2;
      }
      
      public function get gameArena() : SynchronizedGameArena
      {
         return _SafeStr_6616;
      }
      
      public function get gameLevelData() : GameLevelData
      {
         return _SafeStr_3461;
      }
      
      public function get roomType() : String
      {
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6193 = "_-VN"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_3461 = "_-I13"
 * @identifier _SafeStr_6616 = "_-qL"
 */
