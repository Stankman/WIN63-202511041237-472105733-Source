package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import flash.display.BitmapData;
   
   public class GuideStatusBubble implements _SafeCls_6172
   {
      
      private var _SafeStr_2485:int = -1;
      
      private var _asset:BitmapDataAsset;
      
      private var _SafeStr_2347:AvatarVisualization;
      
      private var _relativeDepth:Number = 0;
      
      private var _status:int;
      
      public function GuideStatusBubble(param1:int, param2:AvatarVisualization, param3:int)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2347 = param2;
         _status = param3;
      }
      
      public function set relativeDepth(param1:Number) : void
      {
         _relativeDepth = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2347 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_2347 = null;
         _asset = null;
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         if(_asset && param1)
         {
            param1.asset = _asset.content as BitmapData;
         }
         return false;
      }
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
         if(!param1)
         {
            return;
         }
         param1.visible = true;
         param1.relativeDepth = _relativeDepth;
         param1.alpha = 255;
         var _loc6_:String = _status == 1 ? "user_guide_bubble_png" : "user_guide_requester_bubble_png";
         if(param2 < 48)
         {
            _asset = _SafeStr_2347.getAvatarRendererAsset(_loc6_) as BitmapDataAsset;
            var _loc3_:int = -19;
            var _loc4_:int = -80;
            var _loc5_:int = 32;
         }
         else
         {
            _asset = _SafeStr_2347.getAvatarRendererAsset(_loc6_) as BitmapDataAsset;
            _loc3_ = -19;
            _loc4_ = -120;
         }
         if(_SafeStr_2347.posture == "sit")
         {
            _loc4_ = 0 + 64 / 2;
         }
         else if(_SafeStr_2347.posture == "lay")
         {
            _loc4_ = 0 + 64;
         }
         if(_asset != null)
         {
            param1.asset = _asset.content as BitmapData;
            param1.offsetX = 0;
            param1.offsetY = 0;
            param1.relativeDepth = -0.02;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6172 = "_-CT"
 * @identifier _SafeStr_2347 = "_-t17"
 * @identifier _SafeStr_2485 = "_-O1N"
 */
