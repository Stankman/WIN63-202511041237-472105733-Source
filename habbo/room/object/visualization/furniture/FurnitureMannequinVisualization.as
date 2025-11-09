package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import flash.utils.Dictionary;
   
   public class FurnitureMannequinVisualization extends FurnitureVisualization implements _SafeCls_4502
   {
      
      private static const AVATAR_IMAGE_SPRITE_TAG:String = "avatar_image";
      
      private static var _customPlaceholders:Dictionary;
      
      private static var _SafeStr_8152:int;
      
      private const MANNEQUIN_BODY:String = "hd-99999-99998";
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_3537:int;
      
      private var _needsUpdate:Boolean = false;
      
      private var _dynamicAssetName:String;
      
      private var _SafeStr_2158:AvatarFurnitureVisualizationData;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function FurnitureMannequinVisualization()
      {
         super();
         _SafeStr_8152 = _SafeStr_8152 + 1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      override public function dispose() : void
      {
         if(!_SafeStr_2472)
         {
            _SafeStr_2158 = null;
            _SafeStr_2472 = true;
            if(_dynamicAssetName && assetCollection)
            {
               assetCollection.disposeAsset(_dynamicAssetName);
               _dynamicAssetName = null;
            }
            super.dispose();
            _SafeStr_8152 = _SafeStr_8152 - 1;
            if(_SafeStr_8152 == 0 && _customPlaceholders)
            {
               for each(var _loc1_ in _customPlaceholders)
               {
                  _loc1_.dispose();
               }
               _customPlaceholders = null;
            }
         }
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         _SafeStr_2158 = param1 as AvatarFurnitureVisualizationData;
         super.initialize(param1);
         return true;
      }
      
      override protected function updateObject(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:Boolean = super.updateObject(param1,param2);
         if(_loc3_)
         {
            if(_SafeStr_3537 != param1)
            {
               _SafeStr_3537 = param1;
               addAvatarAsset();
            }
         }
         return _loc3_;
      }
      
      private function addAvatarAsset(param1:Boolean = false) : void
      {
         var _loc3_:_SafeCls_5991 = null;
         var _loc2_:_SafeCls_5991 = null;
         if(!isAvatarAssetReady() || param1)
         {
            _loc3_ = _SafeStr_2158.getAvatar(_SafeStr_2519,_SafeStr_3537,_SafeStr_2253,this);
            if(_loc3_)
            {
               if(_loc3_.isPlaceholder())
               {
                  _loc3_.dispose();
                  _loc2_ = getCustomPlaceholder(_SafeStr_3537);
                  _loc2_.setDirection("full",direction);
                  assetCollection.addAsset(getAvatarAssetName(),_loc2_.getImage("full",true),true);
                  _needsUpdate = true;
                  return;
               }
               _loc3_.setDirection("full",direction);
               if(_dynamicAssetName)
               {
                  assetCollection.disposeAsset(_dynamicAssetName);
               }
               assetCollection.addAsset(getAvatarAssetName(),_loc3_.getImage("full",true),true);
               _dynamicAssetName = getAvatarAssetName();
               _needsUpdate = true;
               _loc3_.dispose();
            }
         }
      }
      
      override public function getSpriteList() : Array
      {
         var _loc1_:_SafeCls_5991 = _SafeStr_2158.getAvatar(_SafeStr_2519,_SafeStr_3537,_SafeStr_2253,this);
         if(_loc1_ == null)
         {
            return super.getSpriteList();
         }
         _loc1_.setDirection("full",direction);
         return _loc1_.getServerRenderData();
      }
      
      private function getCustomPlaceholder(param1:int) : _SafeCls_5991
      {
         if(!_customPlaceholders)
         {
            _customPlaceholders = new Dictionary();
         }
         var _loc2_:_SafeCls_5991 = _customPlaceholders[param1];
         if(_loc2_ == null)
         {
            _loc2_ = _SafeStr_2158.getAvatar("hd-99999-99998",param1,null,null);
            _customPlaceholders[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      override protected function updateModel(param1:Number) : Boolean
      {
         var _loc3_:IRoomObject = null;
         var _loc4_:IRoomObjectModel = null;
         var _loc2_:String = null;
         var _loc5_:Boolean = super.updateModel(param1);
         if(_loc5_)
         {
            _loc3_ = object;
            if(_loc3_ != null)
            {
               _loc4_ = _loc3_.getModel();
               if(_loc4_ != null)
               {
                  _loc2_ = _loc4_.getString("furniture_mannequin_figure");
                  if(_loc2_)
                  {
                     _SafeStr_2253 = _loc4_.getString("furniture_mannequin_gender");
                     _SafeStr_2519 = _loc2_ + "." + "hd-99999-99998";
                     addAvatarAsset();
                  }
               }
            }
         }
         if(!_loc5_)
         {
            _loc5_ = _needsUpdate;
         }
         _needsUpdate = false;
         return _loc5_;
      }
      
      private function isAvatarAssetReady() : Boolean
      {
         return _SafeStr_2519 && getAsset(getAvatarAssetName()) != null;
      }
      
      override protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         var _loc3_:String = getSpriteTag(param1,direction,param2);
         if(_SafeStr_2519 != null && _loc3_ == "avatar_image" && isAvatarAssetReady())
         {
            return getAvatarAssetName();
         }
         return super.getSpriteAssetName(param1,param2);
      }
      
      private function getAvatarAssetName() : String
      {
         var _loc1_:IRoomObject = object;
         if(!_loc1_)
         {
            return null;
         }
         return "mannequin_" + _SafeStr_2519 + "_" + _SafeStr_3537 + "_" + direction + "_" + _loc1_.getId();
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(param1 == _SafeStr_2519)
         {
            addAvatarAsset(true);
         }
      }
      
      override protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:String = getSpriteTag(param1,param2,param3);
         if(_loc4_ == "avatar_image" && isAvatarAssetReady())
         {
            return -getSprite(param3).width / 2;
         }
         return super.getSpriteXOffset(param1,param2,param3);
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:String = getSpriteTag(param1,param2,param3);
         if(_loc4_ == "avatar_image" && isAvatarAssetReady())
         {
            return -getSprite(param3).height;
         }
         return super.getSpriteYOffset(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_8152 = "_-o1U"
 */
