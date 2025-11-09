package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.avatar.animation.ISpriteDataContainer;
   import com.sulake.habbo.avatar.animation._SafeCls_6150;
   import com.sulake.habbo.avatar.animation._SafeCls_6214;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public interface _SafeCls_5991 extends _SafeCls_47
   {
      
      function getCroppedImage(param1:String, param2:Number = 1) : BitmapData;
      
      function getHeadRegPoints(param1:String) : Point;
      
      function getFaceOffset(param1:String) : Point;
      
      function getImage(param1:String, param2:Boolean, param3:Number = 1) : BitmapData;
      
      function getServerRenderData() : Array;
      
      function setDirection(param1:String, param2:int) : void;
      
      function setDirectionAngle(param1:String, param2:int) : void;
      
      function updateAnimationByFrames(param1:int = 1) : void;
      
      function getScale() : String;
      
      function getSprites() : Vector.<ISpriteDataContainer>;
      
      function getLayerData(param1:ISpriteDataContainer) : _SafeCls_6150;
      
      function getAsset(param1:String) : BitmapDataAsset;
      
      function getDirection() : int;
      
      function getFigure() : _SafeCls_6023;
      
      function getPartColor(param1:String) : IPartColor;
      
      function isAnimating() : Boolean;
      
      function getCanvasOffsets() : Array;
      
      function initActionAppends() : void;
      
      function endActionAppends() : void;
      
      function appendAction(param1:String, ... rest) : Boolean;
      
      function get avatarSpriteData() : _SafeCls_6214;
      
      function isPlaceholder() : Boolean;
      
      function forceActionUpdate() : void;
      
      function get animationHasResetOnToggle() : Boolean;
      
      function resetAnimationFrameCounter() : void;
      
      function get mainAction() : String;
      
      function disposeInactiveActionCache() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6023 = "_-c17"
 * @identifier _SafeCls_6150 = "_-Cs"
 * @identifier _SafeCls_6214 = "_-Qw"
 */
