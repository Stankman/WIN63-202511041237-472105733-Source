package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2SnowWarGameStats
   {
      
      private var _SafeStr_3242:int;
      
      private var _SafeStr_3643:int;
      
      public function Game2SnowWarGameStats(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_3242 = param1.readInteger();
         _SafeStr_3643 = param1.readInteger();
      }
      
      public function get playerWithMostKills() : int
      {
         return _SafeStr_3242;
      }
      
      public function get playerWithMostHits() : int
      {
         return _SafeStr_3643;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3242 = "_-S6"
 * @identifier _SafeStr_3643 = "_-v1D"
 */
