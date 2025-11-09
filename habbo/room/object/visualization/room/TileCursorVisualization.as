package com.sulake.habbo.room.object.visualization.room
{
   import com.sulake.habbo.room.object.visualization.furniture.AnimatedFurnitureVisualization;
   
   public class TileCursorVisualization extends AnimatedFurnitureVisualization
   {
      
      private var _SafeStr_9646:Number = 0;
      
      public function TileCursorVisualization()
      {
         super();
      }
      
      public function get tileHeight() : Number
      {
         return _SafeStr_9646;
      }
      
      public function set tileHeight(param1:Number) : void
      {
         _SafeStr_9646 = param1;
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         if(param3 == 1)
         {
            tileHeight = object.getModel().getNumber("tile_cursor_height");
            return -tileHeight * (param1 / 2);
         }
         return super.getSpriteYOffset(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9646 = "_-a1A"
 */
