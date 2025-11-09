package com.sulake.habbo.utils
{
   public class FixedSizeStack
   {
      
      private var _SafeStr_2158:Array = [];
      
      private var _SafeStr_8649:int = 0;
      
      private var _index:int = 0;
      
      public function FixedSizeStack(param1:int)
      {
         super();
         _SafeStr_8649 = param1;
      }
      
      public function reset() : void
      {
         _SafeStr_2158 = [];
         _index = 0;
      }
      
      public function addValue(param1:int) : void
      {
         if(_SafeStr_2158.length < _SafeStr_8649)
         {
            _SafeStr_2158.push(param1);
         }
         else
         {
            _SafeStr_2158[_index] = param1;
         }
         _index = (_index + 1) % _SafeStr_8649;
      }
      
      public function getMax() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_8649)
         {
            if(_SafeStr_2158[_loc1_] > -2147483648)
            {
               var _loc2_:int = int(_SafeStr_2158[_loc1_]);
            }
            _loc1_++;
         }
         return -2147483648;
      }
      
      public function getMin() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_8649)
         {
            if(_SafeStr_2158[_loc1_] < 2147483647)
            {
               var _loc2_:int = int(_SafeStr_2158[_loc1_]);
            }
            _loc1_++;
         }
         return 2147483647;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_8649 = "_-X1J"
 */
