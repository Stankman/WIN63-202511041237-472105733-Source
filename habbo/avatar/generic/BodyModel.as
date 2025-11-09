package com.sulake.habbo.avatar.generic
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.avatar.common.AvatarEditorGridColorItem;
   import com.sulake.habbo.avatar.common.AvatarEditorGridPartItem;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   
   public class BodyModel extends CategoryBaseModel implements _SafeCls_6181, _SafeCls_4502
   {
      
      public function BodyModel(param1:HabboAvatarEditor)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         initCategory("hd");
         _SafeStr_4000 = true;
         if(!_SafeStr_6543)
         {
            _SafeStr_6543 = new BodyView(this);
            if(_SafeStr_6543)
            {
               _SafeStr_6543.init();
            }
         }
      }
      
      override public function switchCategory(param1:String = "") : void
      {
         _SafeStr_6543.switchCategory(param1);
      }
      
      override public function selectColor(param1:String, param2:int, param3:int) : void
      {
         var _loc4_:CategoryData = _SafeStr_3507[param1];
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_.selectColorIndex(param2,param3);
         var _loc5_:AvatarEditorGridColorItem = _loc4_.getSelectedColor(param3);
         if(_loc5_.isDisabledForWearing)
         {
            _SafeStr_2452.openHabboClubAdWindow();
            return;
         }
         _SafeStr_2452.figureData.savePartSetColourId(param1,_loc4_.getSelectedColorIds(),true);
         updateSelectionsFromFigure("hd");
      }
      
      override protected function updateSelectionsFromFigure(param1:String) : void
      {
         var _loc2_:CategoryData = getFaceCategoryData();
         if(!_loc2_)
         {
            return;
         }
         updateIconImage(_loc2_);
      }
      
      private function getFaceCategoryData() : CategoryData
      {
         if(!_SafeStr_3507)
         {
            return null;
         }
         var _loc1_:CategoryData = _SafeStr_3507["hd"];
         if(_loc1_ == null)
         {
            return null;
         }
         var _loc3_:int = _SafeStr_2452.figureData.getPartSetId("hd");
         var _loc2_:Array = _SafeStr_2452.figureData.getColourIds("hd");
         _loc1_.selectPartId(_loc3_);
         _loc1_.selectColorIds(_loc2_);
         return _loc1_;
      }
      
      private function updateIconImage(param1:CategoryData, param2:String = null) : void
      {
         for each(var _loc3_ in param1.parts)
         {
            if(_loc3_.partSet)
            {
               var _loc5_:String = _SafeStr_2452.figureData.getFigureStringWithFace(_loc3_.id);
               if(param2 == null || param2 == null)
               {
                  var _loc4_:_SafeCls_5991 = _SafeStr_2452.manager.avatarRenderManager.createAvatarImage(null,"h",null,this);
                  _loc3_.iconImage = null.getCroppedImage("head");
                  null.dispose();
               }
            }
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc2_:CategoryData = getFaceCategoryData();
         if(!_loc2_)
         {
            return;
         }
         updateIconImage(_loc2_,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_3507 = "_-S1m"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
