package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.utils.IGraphicAsset;
   
   public class _SafeCls_6013 extends AnimatedFurnitureVisualization
   {
      
      private static const BADGE_SPRITE_TAG:String = "BADGE";
      
      private var _SafeStr_8235:String = "";
      
      private var _SafeStr_8584:String = "";
      
      private var _SafeStr_9344:int = -1;
      
      public function _SafeCls_6013()
      {
         super();
      }
      
      override protected function updateModel(param1:Number) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:Boolean = super.updateModel(param1);
         if(!isNaN(object.getModel().getNumber("furniture_badge_image_status")))
         {
            _loc2_ = object.getModel().getNumber("furniture_badge_image_status") != 0;
            if(_loc2_ && _SafeStr_8235 == "")
            {
               _SafeStr_8235 = object.getModel().getString("furniture_badge_asset_name");
               if(_SafeStr_8584 == "")
               {
                  _SafeStr_8584 = _SafeStr_8235 + "_32";
               }
               if(object.getModel().hasNumber("furniture_badge_visible_in_state"))
               {
                  _SafeStr_9344 = object.getModel().getNumber("furniture_badge_visible_in_state");
               }
               _loc3_ = true;
            }
         }
         return _loc3_;
      }
      
      override protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         var _loc3_:String = getSpriteTag(param1,direction,param2);
         if(_loc3_ != "BADGE" || _SafeStr_9344 != -1 && object.getState(0) != _SafeStr_9344)
         {
            return super.getSpriteAssetName(param1,param2);
         }
         if(param1 == 32)
         {
            return _SafeStr_8584;
         }
         return _SafeStr_8235;
      }
      
      override protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = super.getSpriteXOffset(param1,param2,param3);
         if(getSpriteTag(param1,param2,param3) == "BADGE")
         {
            var _loc5_:IGraphicAsset = getAsset(param1 == 32 ? _SafeStr_8584 : _SafeStr_8235,param3);
            if(param1 == 64)
            {
               _loc4_ += (40 - null.width) / 2;
               if(param2 == 2 && (type == "china_c24_resolution1" || type == "china_c24_resolution2"))
               {
                  _loc4_ -= 40;
               }
            }
            else
            {
               _loc4_ += (20 - null.width) / 2;
            }
         }
         return _loc4_;
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = super.getSpriteYOffset(param1,param2,param3);
         if(getSpriteTag(param1,param2,param3) == "BADGE")
         {
            var _loc5_:IGraphicAsset = getAsset(param1 == 32 ? _SafeStr_8584 : _SafeStr_8235,param3);
            if(param1 == 64)
            {
               _loc4_ += (40 - null.height) / 2;
            }
            else
            {
               _loc4_ += (20 - null.height) / 2;
            }
         }
         return _loc4_;
      }
      
      override protected function getLibraryAssetNameForSprite(param1:IGraphicAsset, param2:IRoomObjectSprite) : String
      {
         if(param2.tag == "BADGE")
         {
            return "%image.library.url%album1584/" + param2.assetName.replace("badge_","") + ".png";
         }
         return super.getLibraryAssetNameForSprite(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6013 = "_-D2I"
 * @identifier _SafeStr_8235 = "_-W19"
 * @identifier _SafeStr_8584 = "_-j17"
 * @identifier _SafeStr_9344 = "_-P1K"
 */
