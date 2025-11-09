package com.sulake.habbo.session
{
   import flash.display.BitmapData;
   
   public class BadgeInfo
   {
      
      private var _SafeStr_2940:BitmapData;
      
      private var _SafeStr_9758:Boolean;
      
      public function BadgeInfo(param1:BitmapData, param2:Boolean)
      {
         super();
         _SafeStr_2940 = param1;
         _SafeStr_9758 = param2;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_2940;
      }
      
      public function get placeHolder() : Boolean
      {
         return _SafeStr_9758;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_9758 = "_-rl"
 */
