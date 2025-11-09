package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2GameResult
   {
      
      public static const _SafeStr_4259:int = 0;
      
      public static const _SafeStr_4253:int = 1;
      
      public static const _SafeStr_4209:int = 2;
      
      private var _SafeStr_3521:Boolean;
      
      private var _SafeStr_2763:int;
      
      private var _SafeStr_3047:int;
      
      public function Game2GameResult(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_3521 = param1.readBoolean();
         _SafeStr_2763 = param1.readInteger();
         _SafeStr_3047 = param1.readInteger();
      }
      
      public function get isDeathMatch() : Boolean
      {
         return _SafeStr_3521;
      }
      
      public function get resultType() : int
      {
         return _SafeStr_2763;
      }
      
      public function get winnerId() : int
      {
         return _SafeStr_3047;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2763 = "_-Hn"
 * @identifier _SafeStr_3047 = "_-lM"
 * @identifier _SafeStr_3521 = "_-YH"
 * @identifier _SafeStr_4209 = "_-E1B"
 * @identifier _SafeStr_4253 = "_-Y19"
 * @identifier _SafeStr_4259 = "_-b1U"
 */
