package com.sulake.habbo.friendbar.onBoardingHcSteps
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Matrix;
   
   public class Background extends Sprite implements _SafeCls_47
   {
      
      private static const background_tiles_png:Class = _SafeCls_6499;
      
      private var _backgroundImage:BitmapData;
      
      private var _SafeStr_2472:Boolean;
      
      private var _SafeStr_2279:Sprite;
      
      public function Background()
      {
         super();
         addEventListener("addedToStage",onAddedToStage);
         addEventListener("removedFromStage",onRemovedFromStage);
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
         while(numChildren > 0)
         {
            removeChildAt(0);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         _SafeStr_2279 = new Sprite();
         var _loc2_:Bitmap = new background_tiles_png();
         _backgroundImage = _loc2_.bitmapData;
         addChild(_SafeStr_2279);
         resize();
      }
      
      protected function stageChangeResize(param1:Event) : void
      {
         resize();
      }
      
      public function resize() : void
      {
         var _loc2_:String = null;
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc1_:Matrix = null;
         var _loc6_:String = null;
         if(stage)
         {
            _loc2_ = "linear";
            _loc5_ = [809599,801381];
            _loc3_ = [1,1];
            _loc4_ = [127,255];
            _loc1_ = new Matrix();
            _loc1_.createGradientBox(50,100,0,0,0);
            _loc1_.rotate(3.141592653589793 / 2);
            _loc1_.scale(stage.stageWidth / 50,stage.stageHeight / 100);
            _loc6_ = "pad";
            graphics.beginGradientFill(_loc2_,_loc5_,_loc3_,_loc4_,_loc1_,_loc6_);
            graphics.drawRect(0,0,stage.stageWidth,stage.stageHeight);
            if(_SafeStr_2279 != null)
            {
               _SafeStr_2279.graphics.clear();
               _SafeStr_2279.graphics.beginBitmapFill(_backgroundImage);
               _SafeStr_2279.graphics.drawRect(0,0,stage.stageWidth,stage.stageHeight);
               _SafeStr_2279.graphics.endFill();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6499 = "hitchTile_png$006e1503c5276c204650a8d8730bac6b-2096210097"
 * @identifier _SafeStr_2279 = "_-61n"
 * @identifier _SafeStr_2472 = "_-71o"
 */
