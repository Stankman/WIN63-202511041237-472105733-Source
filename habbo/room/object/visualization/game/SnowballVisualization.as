package com.sulake.habbo.room.object.visualization.game
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_6100;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.RoomObjectSpriteVisualization;
   import com.sulake.room.utils.IRoomGeometry;
   import flash.display.BitmapData;
   
   public class SnowballVisualization extends RoomObjectSpriteVisualization
   {
      
      private static const SNOWBALL_ASSET_NAME:String = "snowball_small_png";
      
      private static const SNOWBALL_SHADOW_ASSET_NAME:String = "snowball_small_shadow_png";
      
      private static const _SafeStr_10650:int = 16;
      
      private var _SafeStr_2158:_SafeCls_6100;
      
      private var _SafeStr_7474:IRoomObjectSprite;
      
      public function SnowballVisualization()
      {
         super();
      }
      
      override public function dispose() : void
      {
         _SafeStr_7474 = null;
         super.dispose();
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         _SafeStr_2158 = param1 as _SafeCls_6100;
         createSprites(2);
         var _loc2_:BitmapDataAsset = _SafeStr_2158.assets.getAssetByName("snowball_small_png") as BitmapDataAsset;
         getSprite(0).asset = null.content as BitmapData;
         _loc2_ = _SafeStr_2158.assets.getAssetByName("snowball_small_shadow_png") as BitmapDataAsset;
         _SafeStr_7474 = getSprite(1);
         _SafeStr_7474.asset = null.content as BitmapData;
         _SafeStr_7474.alpha = 100;
         _SafeStr_7474.relativeDepth = 1;
         return true;
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         _SafeStr_7474.offsetY = object.getLocation().z * 16;
         _SafeStr_7474.alpha = Math.max(0,100 - _SafeStr_7474.offsetY / 10);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6100 = "_-n1e"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_7474 = "_-F2W"
 * @identifier _SafeStr_10650 = "_-U1Q"
 */
