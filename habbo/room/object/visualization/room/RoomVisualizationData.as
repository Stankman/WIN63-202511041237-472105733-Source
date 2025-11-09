package com.sulake.habbo.room.object.visualization.room
{
   import com.sulake.habbo.room.object.visualization.room.mask.PlaneMaskManager;
   import com.sulake.habbo.room.object.visualization.room.rasterizer._SafeCls_6255;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.animated.LandscapeRasterizer;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.FloorRasterizer;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.WallAdRasterizer;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.WallRasterizer;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.utils._SafeCls_5984;
   
   public class RoomVisualizationData implements IRoomObjectVisualizationData
   {
      
      private var _SafeStr_7300:WallRasterizer;
      
      private var _SafeStr_7247:FloorRasterizer;
      
      private var _SafeStr_7712:WallAdRasterizer;
      
      private var _SafeStr_7332:LandscapeRasterizer;
      
      private var _SafeStr_7592:PlaneMaskManager;
      
      private var _SafeStr_2186:Boolean = false;
      
      public function RoomVisualizationData()
      {
         super();
         _SafeStr_7300 = new WallRasterizer();
         _SafeStr_7247 = new FloorRasterizer();
         _SafeStr_7712 = new WallAdRasterizer();
         _SafeStr_7332 = new LandscapeRasterizer();
         _SafeStr_7592 = new PlaneMaskManager();
      }
      
      public function get initialized() : Boolean
      {
         return _SafeStr_2186;
      }
      
      public function get floorRasterizer() : _SafeCls_6255
      {
         return _SafeStr_7247;
      }
      
      public function get wallRasterizer() : _SafeCls_6255
      {
         return _SafeStr_7300;
      }
      
      public function get wallAdRasterizr() : WallAdRasterizer
      {
         return _SafeStr_7712;
      }
      
      public function get landscapeRasterizer() : _SafeCls_6255
      {
         return _SafeStr_7332;
      }
      
      public function get maskManager() : PlaneMaskManager
      {
         return _SafeStr_7592;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7300 != null)
         {
            _SafeStr_7300.dispose();
            _SafeStr_7300 = null;
         }
         if(_SafeStr_7247 != null)
         {
            _SafeStr_7247.dispose();
            _SafeStr_7247 = null;
         }
         if(_SafeStr_7712 != null)
         {
            _SafeStr_7712.dispose();
            _SafeStr_7712 = null;
         }
         if(_SafeStr_7332 != null)
         {
            _SafeStr_7332.dispose();
            _SafeStr_7332 = null;
         }
         if(_SafeStr_7592 != null)
         {
            _SafeStr_7592.dispose();
            _SafeStr_7592 = null;
         }
      }
      
      public function clearCache() : void
      {
         if(_SafeStr_7300 != null)
         {
            _SafeStr_7300.clearCache();
         }
         if(_SafeStr_7247 != null)
         {
            _SafeStr_7247.clearCache();
         }
         if(_SafeStr_7332 != null)
         {
            _SafeStr_7332.clearCache();
         }
      }
      
      public function initialize(param1:XML) : Boolean
      {
         var _loc4_:XML = null;
         var _loc3_:XML = null;
         var _loc7_:XML = null;
         var _loc11_:XML = null;
         var _loc6_:XML = null;
         reset();
         if(param1 == null)
         {
            return false;
         }
         var _loc5_:XMLList = param1.wallData;
         if(_loc5_.length() > 0)
         {
            _loc4_ = _loc5_[0];
            _SafeStr_7300.initialize(_loc4_);
         }
         var _loc2_:XMLList = param1.floorData;
         if(_loc2_.length() > 0)
         {
            _loc3_ = _loc2_[0];
            _SafeStr_7247.initialize(_loc3_);
         }
         var _loc10_:XMLList = param1.wallAdData;
         if(_loc10_.length() > 0)
         {
            _loc7_ = _loc10_[0];
            _SafeStr_7712.initialize(_loc7_);
         }
         var _loc8_:XMLList = param1.landscapeData;
         if(_loc8_.length() > 0)
         {
            _loc11_ = _loc8_[0];
            _SafeStr_7332.initialize(_loc11_);
         }
         var _loc9_:XMLList = param1.maskData;
         if(_loc9_.length() > 0)
         {
            _loc6_ = _loc9_[0];
            _SafeStr_7592.initialize(_loc6_);
         }
         return true;
      }
      
      public function initializeAssetCollection(param1:_SafeCls_5984) : void
      {
         if(_SafeStr_2186)
         {
            return;
         }
         _SafeStr_7300.initializeAssetCollection(param1);
         _SafeStr_7247.initializeAssetCollection(param1);
         _SafeStr_7712.initializeAssetCollection(param1);
         _SafeStr_7332.initializeAssetCollection(param1);
         _SafeStr_7592.initializeAssetCollection(param1);
         _SafeStr_2186 = true;
      }
      
      protected function reset() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5984 = "_-117"
 * @identifier _SafeCls_6255 = "_-vH"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_7247 = "_-Ij"
 * @identifier _SafeStr_7300 = "_-i1y"
 * @identifier _SafeStr_7332 = "_-E1V"
 * @identifier _SafeStr_7592 = "_-01k"
 * @identifier _SafeStr_7712 = "_-21V"
 */
