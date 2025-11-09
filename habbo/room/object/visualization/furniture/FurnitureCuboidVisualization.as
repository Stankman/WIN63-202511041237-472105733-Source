package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.core.assets.AssetLibrary;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.RoomObjectSpriteVisualization;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class FurnitureCuboidVisualization extends RoomObjectSpriteVisualization
   {
      
      private var _SafeStr_7240:AssetLibrary = null;
      
      private var _SafeStr_2140:Array = [];
      
      private var _SafeStr_8997:Boolean = false;
      
      private var _SafeStr_8084:int = 0;
      
      public function FurnitureCuboidVisualization()
      {
         super();
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:FurniturePlane = null;
         super.dispose();
         if(_SafeStr_7240 != null)
         {
            _SafeStr_7240.dispose();
            _SafeStr_7240 = null;
         }
         if(_SafeStr_2140 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_2140.length)
            {
               _loc1_ = _SafeStr_2140[_loc2_] as FurniturePlane;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_2140 = null;
         }
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         reset();
         return true;
      }
      
      protected function defineSprites() : void
      {
         createSprites(1);
      }
      
      protected function initializePlanes() : void
      {
         var _loc4_:IVector3d = null;
         var _loc1_:FurniturePlane = null;
         if(_SafeStr_8997)
         {
            return;
         }
         var _loc6_:IRoomObject = object;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc2_:Number = Number(_loc6_.getModel().getNumber("furniture_size_x"));
         var _loc9_:Number = Number(_loc6_.getModel().getNumber("furniture_size_y"));
         var _loc10_:Number = Number(_loc6_.getModel().getNumber("furniture_size_z"));
         if(isNaN(_loc2_) || isNaN(_loc9_) || isNaN(_loc10_))
         {
            return;
         }
         var _loc5_:Vector3d = new Vector3d(_loc2_,0,0);
         var _loc7_:Vector3d = new Vector3d(0,_loc9_,0);
         var _loc3_:Vector3d = new Vector3d(-0.5,-0.5,0);
         if(_loc3_ != null && _loc5_ != null && _loc7_ != null)
         {
            _loc4_ = Vector3d.crossProduct(_loc5_,_loc7_);
            _loc1_ = new FurniturePlane(_loc3_,_loc5_,_loc7_);
            _loc1_.color = 16776960;
            _SafeStr_2140.push(_loc1_);
            _SafeStr_8997 = true;
            defineSprites();
            return;
         }
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         var _loc5_:IRoomObject = object;
         if(_loc5_ == null)
         {
            return;
         }
         if(_SafeStr_7240 == null)
         {
            _SafeStr_7240 = new AssetLibrary("furniture cuboid visualization - " + _loc5_.getInstanceId());
         }
         if(param1 == null)
         {
            return;
         }
         initializePlanes();
         updatePlanes(param1,param2);
      }
      
      protected function updatePlanes(param1:IRoomGeometry, param2:int) : void
      {
         var _loc10_:IRoomObject = object;
         if(_loc10_ == null)
         {
            return;
         }
         if(param1 == null || _SafeStr_7240 == null)
         {
            return;
         }
         _SafeStr_8084 = _SafeStr_8084 + 1;
         var _loc4_:* = param2;
         var _loc6_:int = 0;
         while(0 < _SafeStr_2140.length)
         {
            var _loc7_:Boolean = false;
            var _loc13_:String = "plane " + 0 + " " + param1.scale;
            var _loc14_:BitmapDataAsset = _SafeStr_7240.getAssetByName(null) as BitmapDataAsset;
            if(_loc14_ == null)
            {
               _loc14_ = new BitmapDataAsset(_SafeStr_7240.getAssetTypeDeclarationByClass(BitmapDataAsset));
               _SafeStr_7240.setAsset(null,null);
            }
            var _loc3_:FurniturePlane = _SafeStr_2140[0] as FurniturePlane;
            _loc14_ = null;
            var _loc12_:IRoomObjectSprite = getSprite(0);
            if(_loc12_ != null)
            {
               null.visible = false;
               null.asset = null;
               null.relativeDepth = null.relativeDepth;
            }
            _loc6_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2140 = "_-4O"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_8084 = "_-H19"
 * @identifier _SafeStr_8997 = "_-n1p"
 */
