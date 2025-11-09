package com.sulake.habbo.room.object.visualization.room.utils
{
   import flash.display.BitmapData;
   
   public class PlaneBitmapData
   {
      
      private var _bitmap:BitmapData = null;
      
      private var _SafeStr_3021:int = 0;
      
      public function PlaneBitmapData(param1:BitmapData, param2:int)
      {
         super();
         _bitmap = param1;
         _SafeStr_3021 = param2;
      }
      
      public function get bitmap() : BitmapData
      {
         return _bitmap;
      }
      
      public function get timeStamp() : int
      {
         return _SafeStr_3021;
      }
      
      public function dispose() : void
      {
         _bitmap = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3021 = "_-LP"
 */
