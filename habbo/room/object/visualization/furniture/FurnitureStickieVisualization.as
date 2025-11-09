package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   
   public class FurnitureStickieVisualization extends FurnitureVisualization
   {
      
      private var _SafeStr_2158:FurnitureVisualizationData = null;
      
      public function FurnitureStickieVisualization()
      {
         super();
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         _SafeStr_2158 = param1 as FurnitureVisualizationData;
         return super.initialize(param1);
      }
      
      override protected function getSpriteColor(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_2158 == null)
         {
            return 16777215;
         }
         return _SafeStr_2158.getColor(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2158 = "_-G1A"
 */
