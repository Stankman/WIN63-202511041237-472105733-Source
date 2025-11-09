package com.sulake.habbo.room.object.visualization.game
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_6100;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.RoomObjectSpriteVisualization;
   import com.sulake.room.utils.IRoomGeometry;
   import flash.display.BitmapData;
   
   public class SnowSplashVisualization extends RoomObjectSpriteVisualization
   {
      
      private static const FRAME_ASSET_NAMES:Array = ["snowball_splash_1","snowball_splash_2","snowball_splash_3"];
      
      private var _frameNumber:int = 0;
      
      private var _SafeStr_2158:_SafeCls_6100;
      
      public function SnowSplashVisualization()
      {
         super();
      }
      
      public function get isDone() : Boolean
      {
         return _frameNumber >= FRAME_ASSET_NAMES.length;
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         _SafeStr_2158 = param1 as _SafeCls_6100;
         createSprites(1);
         var _loc2_:BitmapDataAsset = _SafeStr_2158.assets.getAssetByName(FRAME_ASSET_NAMES[_frameNumber]) as BitmapDataAsset;
         getSprite(0).asset = null.content as BitmapData;
         return true;
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         _frameNumber = _frameNumber + 1;
         getSprite(0).asset = isDone ? null : _SafeStr_2158.assets.getAssetByName(FRAME_ASSET_NAMES[_frameNumber]).content as BitmapData;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6100 = "_-n1e"
 * @identifier _SafeStr_2158 = "_-G1A"
 */
