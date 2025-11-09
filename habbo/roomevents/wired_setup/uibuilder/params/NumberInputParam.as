package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class NumberInputParam
   {
      
      public static var DEFAULT:TextInputParam = new TextInputParam();
      
      private var _SafeStr_9082:int;
      
      private var _min:int;
      
      private var _SafeStr_8319:int;
      
      private var _width:int;
      
      private var _SafeStr_7977:int;
      
      private var _SafeStr_8035:Boolean;
      
      private var _SafeStr_9589:Boolean;
      
      public function NumberInputParam(param1:int, param2:int, param3:int, param4:int = 45, param5:int = 0, param6:Boolean = false, param7:Boolean = false)
      {
         super();
         _SafeStr_9082 = param1;
         _min = param2;
         _SafeStr_8319 = param3;
         _SafeStr_7977 = param5;
         _SafeStr_8035 = param6;
         _width = param4;
         _SafeStr_9589 = param7;
      }
      
      public function get initialValue() : int
      {
         return _SafeStr_9082;
      }
      
      public function get min() : int
      {
         return _min;
      }
      
      public function get max() : int
      {
         return _SafeStr_8319;
      }
      
      public function get precision() : int
      {
         return _SafeStr_7977;
      }
      
      public function get endsWithFive() : Boolean
      {
         return _SafeStr_8035;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get nonDecimalNotations() : Boolean
      {
         return _SafeStr_9589;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7977 = "_-6E"
 * @identifier _SafeStr_8035 = "_-N1K"
 * @identifier _SafeStr_8319 = "_-21h"
 * @identifier _SafeStr_9082 = "_-O2o"
 * @identifier _SafeStr_9589 = "_-yJ"
 */
