package com.sulake.habbo.sound.music
{
   import flash.utils.getTimer;
   
   public class SongStartRequestData
   {
      
      private var _SafeStr_2600:int;
      
      private var _SafeStr_9367:Number;
      
      private var _playLength:Number;
      
      private var _playRequestTime:int;
      
      private var _SafeStr_9470:Number;
      
      private var _SafeStr_9731:Number;
      
      public function SongStartRequestData(param1:int, param2:Number, param3:Number, param4:Number = 2, param5:Number = 1)
      {
         super();
         _SafeStr_2600 = param1;
         _SafeStr_9367 = param2;
         _playLength = param3;
         _SafeStr_9470 = param4;
         _SafeStr_9731 = param5;
         _playRequestTime = getTimer();
      }
      
      public function get songId() : int
      {
         return _SafeStr_2600;
      }
      
      public function get startPos() : Number
      {
         if(_SafeStr_9367 < 0)
         {
            return 0;
         }
         return _SafeStr_9367 + (getTimer() - _playRequestTime) / 1000;
      }
      
      public function get playLength() : Number
      {
         return _playLength;
      }
      
      public function get fadeInSeconds() : Number
      {
         return _SafeStr_9470;
      }
      
      public function get fadeOutSeconds() : Number
      {
         return _SafeStr_9731;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2600 = "_-52B"
 * @identifier _SafeStr_9367 = "_-H8"
 * @identifier _SafeStr_9470 = "_-I1o"
 * @identifier _SafeStr_9731 = "_-TT"
 */
