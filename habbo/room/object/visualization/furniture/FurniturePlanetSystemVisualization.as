package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.utils.Vector3d;
   
   public class FurniturePlanetSystemVisualization extends AnimatedFurnitureVisualization
   {
      
      private var _SafeStr_6923:Array;
      
      private var _SafeStr_8979:Array;
      
      private var _offsetArray:Array = [];
      
      private var _SafeStr_9937:Vector3d = new Vector3d(0,0,0);
      
      public function FurniturePlanetSystemVisualization()
      {
         super();
      }
      
      override public function dispose() : void
      {
         var _loc1_:FurniturePlanetSystemVisualizationPlanetObject = null;
         if(_SafeStr_6923 != null)
         {
            while(_SafeStr_6923.length > 0)
            {
               _loc1_ = _SafeStr_6923.shift();
               _loc1_.dispose();
            }
         }
         _SafeStr_6923 = null;
         _SafeStr_8979 = null;
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         var _loc2_:FurniturePlanetSystemVisualizationPlanetObject = null;
         var _loc3_:int = 0;
         if(_SafeStr_6923 == null && spriteCount > 0)
         {
            if(!readDefinition())
            {
               return 0;
            }
         }
         if(_SafeStr_6923 != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_6923.length)
            {
               _loc2_ = _SafeStr_6923[_loc3_];
               _loc2_.update(_offsetArray,_SafeStr_9937,param1);
               _loc3_++;
            }
            return super.updateAnimation(param1);
         }
         return 0;
      }
      
      override protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         if(param3 < _offsetArray.length)
         {
            return _offsetArray[param3].x;
         }
         return super.getSpriteXOffset(param1,param2,param3);
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         if(param3 < _offsetArray.length)
         {
            return _offsetArray[param3].y;
         }
         return super.getSpriteYOffset(param1,param2,param3);
      }
      
      override protected function getSpriteZOffset(param1:int, param2:int, param3:int) : Number
      {
         if(param3 < _offsetArray.length)
         {
            return _offsetArray[param3].z;
         }
         return super.getSpriteZOffset(param1,param2,param3);
      }
      
      private function readDefinition() : Boolean
      {
         var _loc2_:IRoomObject = object;
         if(_loc2_ == null)
         {
            return false;
         }
         var _loc6_:IRoomObjectModel = _loc2_.getModel();
         if(_loc6_ == null)
         {
            return false;
         }
         var _loc8_:String = _loc6_.getString("furniture_planetsystem_data");
         var _loc7_:XMLList = XMLList(_loc8_);
         var _loc3_:XMLList = _loc7_.children();
         var _loc1_:int = int(_loc3_.length());
         _SafeStr_6923 = [];
         _SafeStr_8979 = [];
         var _loc5_:int = 0;
         while(0 < _loc1_)
         {
            var _loc9_:XML = _loc3_[0];
            var _loc4_:IRoomObjectSprite = getSprite(0);
            if(_loc4_ != null)
            {
               addPlanet(null.@name,0,null.@parent,Number(null.@radius),Number(null.@arcspeed),Number(null.@arcoffset),Number(null.@height));
            }
            _loc5_++;
         }
         return true;
      }
      
      private function addPlanet(param1:String, param2:int, param3:String, param4:Number, param5:Number, param6:Number, param7:Number) : void
      {
         var _loc8_:FurniturePlanetSystemVisualizationPlanetObject = null;
         if(_SafeStr_6923 == null)
         {
            return;
         }
         var _loc9_:FurniturePlanetSystemVisualizationPlanetObject = new FurniturePlanetSystemVisualizationPlanetObject(param1,param2,param4,param5,param6,param7);
         _loc8_ = getPlanet(param3);
         if(_loc8_ != null)
         {
            _loc8_.addChild(_loc9_);
         }
         else
         {
            _SafeStr_6923.push(_loc9_);
            _SafeStr_8979.push(param1);
         }
      }
      
      private function getPlanet(param1:String) : FurniturePlanetSystemVisualizationPlanetObject
      {
         var _loc2_:FurniturePlanetSystemVisualizationPlanetObject = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6923.length)
         {
            _loc2_ = _SafeStr_6923[_loc3_];
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
            if(_loc2_.hasChild(param1))
            {
               return _loc2_.getChild(param1);
            }
            _loc3_++;
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6923 = "_-31T"
 * @identifier _SafeStr_8979 = "_-MK"
 * @identifier _SafeStr_9937 = "_-IP"
 */
