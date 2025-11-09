package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class FullGameStatusData
   {
      
      private var _SafeStr_3712:int;
      
      private var _SafeStr_3154:int;
      
      private var _SafeStr_2851:GameObjectsData;
      
      private var _numberOfTeams:int;
      
      private var _SafeStr_3447:GameStatusData;
      
      public function FullGameStatusData(param1:IMessageDataWrapper)
      {
         super();
         parse(param1);
      }
      
      public function get remainingTimeSeconds() : int
      {
         return _SafeStr_3712;
      }
      
      public function get durationInSeconds() : int
      {
         return _SafeStr_3154;
      }
      
      public function get gameObjects() : GameObjectsData
      {
         return _SafeStr_2851;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      public function get gameStatus() : GameStatusData
      {
         return _SafeStr_3447;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         param1.readInteger();
         _SafeStr_3712 = param1.readInteger();
         _SafeStr_3154 = param1.readInteger();
         _SafeStr_2851 = new GameObjectsData(param1);
         param1.readInteger();
         _numberOfTeams = param1.readInteger();
         _SafeStr_3447 = new GameStatusData(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2851 = "_-sj"
 * @identifier _SafeStr_3154 = "_-h1b"
 * @identifier _SafeStr_3447 = "_-215"
 * @identifier _SafeStr_3712 = "_-v1"
 */
