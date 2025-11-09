package com.sulake.habbo.room.object.visualization.room
{
   public class RoomPlaneBitmapMask
   {
      
      private var _SafeStr_2391:String = null;
      
      private var _SafeStr_3659:Number = 0;
      
      private var _SafeStr_3178:Number = 0;
      
      public function RoomPlaneBitmapMask(param1:String, param2:Number, param3:Number)
      {
         super();
         _SafeStr_2391 = param1;
         _SafeStr_3659 = param2;
         _SafeStr_3178 = param3;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get leftSideLoc() : Number
      {
         return _SafeStr_3659;
      }
      
      public function get rightSideLoc() : Number
      {
         return _SafeStr_3178;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_3178 = "_-Q1l"
 * @identifier _SafeStr_3659 = "_-2D"
 */
