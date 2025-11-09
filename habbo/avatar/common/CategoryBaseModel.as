package com.sulake.habbo.avatar.common
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.inventory._SafeCls_4308;
   
   public class CategoryBaseModel implements _SafeCls_6181
   {
      
      protected var _SafeStr_3507:_SafeCls_58;
      
      protected var _SafeStr_2452:HabboAvatarEditor;
      
      protected var _SafeStr_4000:Boolean = false;
      
      protected var _SafeStr_6543:_SafeCls_6310;
      
      private var _SafeStr_2472:Boolean;
      
      public function CategoryBaseModel(param1:HabboAvatarEditor)
      {
         super();
         _SafeStr_2452 = param1;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
         }
         _SafeStr_6543 = null;
         _SafeStr_3507 = null;
         _SafeStr_2452 = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      protected function init() : void
      {
         if(!_SafeStr_3507)
         {
            _SafeStr_3507 = new _SafeCls_58();
         }
      }
      
      public function reset() : void
      {
         _SafeStr_4000 = false;
         for each(var _loc1_ in _SafeStr_3507)
         {
            if(_loc1_)
            {
               _loc1_.dispose();
            }
         }
         _SafeStr_3507 = new _SafeCls_58();
         if(_SafeStr_6543)
         {
            _SafeStr_6543.reset();
         }
      }
      
      protected function initCategory(param1:String) : void
      {
         var _loc2_:CategoryData = _SafeStr_3507[param1];
         if(_loc2_ == null)
         {
            var _loc3_:CategoryData = _SafeStr_2452.generateDataContent(this,param1);
         }
      }
      
      public function switchCategory(param1:String = "") : void
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.switchCategory(param1);
         }
      }
      
      protected function updateSelectionsFromFigure(param1:String) : void
      {
         if(!_SafeStr_3507 || !_SafeStr_2452 || !_SafeStr_2452.figureData)
         {
            return;
         }
         var _loc2_:CategoryData = _SafeStr_3507[param1];
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = _SafeStr_2452.figureData.getPartSetId(param1);
         var _loc3_:Array = _SafeStr_2452.figureData.getColourIds(param1);
         if(!_loc3_)
         {
            _loc3_ = [];
         }
         _loc2_.selectPartId(_loc4_);
         _loc2_.selectColorIds(_loc3_);
         if(_SafeStr_6543)
         {
            _SafeStr_6543.showPalettes(param1,_loc3_.length);
         }
      }
      
      public function hasClubItemsOverLevel(param1:int) : Boolean
      {
         if(!_SafeStr_3507)
         {
            return false;
         }
         for each(var _loc3_ in _SafeStr_3507.getValues())
         {
            if(_loc3_ != null)
            {
               var _loc2_:Boolean = _loc3_.hasClubSelectionsOverLevel(param1);
            }
         }
         return false;
      }
      
      public function hasInvalidSellableItems(param1:_SafeCls_4308) : Boolean
      {
         if(!_SafeStr_3507)
         {
            return false;
         }
         for each(var _loc3_ in _SafeStr_3507.getValues())
         {
            if(_loc3_ != null)
            {
               var _loc2_:Boolean = _loc3_.hasInvalidSellableItems(param1);
            }
         }
         return false;
      }
      
      public function stripClubItemsOverLevel(param1:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc7_:CategoryData = null;
         var _loc5_:Boolean = false;
         var _loc3_:AvatarEditorGridPartItem = null;
         if(!_SafeStr_3507)
         {
            return false;
         }
         var _loc8_:Array = _SafeStr_3507.getKeys();
         var _loc4_:Boolean = false;
         _loc6_ = 0;
         while(_loc6_ < _loc8_.length)
         {
            _loc2_ = _loc8_[_loc6_];
            _loc7_ = _SafeStr_3507[_loc2_];
            _loc5_ = false;
            if(_loc7_.stripClubItemsOverLevel(param1))
            {
               _loc5_ = true;
            }
            if(_loc7_.stripClubColorsOverLevel(param1))
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc3_ = _loc7_.getCurrentPart();
               if(_loc3_ && _SafeStr_2452 && _SafeStr_2452.figureData && _loc7_)
               {
                  _SafeStr_2452.figureData.savePartData(_loc2_,_loc3_.id,_loc7_.getSelectedColorIds(),true);
               }
               _loc4_ = true;
            }
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function stripInvalidSellableItems() : Boolean
      {
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc6_:CategoryData = null;
         var _loc4_:Boolean = false;
         var _loc2_:AvatarEditorGridPartItem = null;
         if(!_SafeStr_3507)
         {
            return false;
         }
         var _loc7_:Array = _SafeStr_3507.getKeys();
         var _loc3_:Boolean = false;
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            _loc1_ = _loc7_[_loc5_];
            _loc6_ = _SafeStr_3507[_loc1_];
            _loc4_ = false;
            if(_loc6_.stripInvalidSellableItems(_SafeStr_2452.manager.inventory))
            {
               _loc4_ = true;
            }
            if(_loc4_)
            {
               _loc2_ = _loc6_.getCurrentPart();
               if(_loc2_ && _SafeStr_2452 && _SafeStr_2452.figureData && _loc6_)
               {
                  _SafeStr_2452.figureData.savePartData(_loc1_,_loc2_.id,_loc6_.getSelectedColorIds(),true);
               }
               _loc3_ = true;
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function selectPart(param1:String, param2:int) : void
      {
         var _loc3_:CategoryData = _SafeStr_3507[param1];
         if(_loc3_ == null)
         {
            return;
         }
         var _loc5_:int = _loc3_.selectedPartIndex;
         _loc3_.selectPartIndex(param2);
         var _loc4_:AvatarEditorGridPartItem = _loc3_.getCurrentPart();
         if(!_loc4_)
         {
            return;
         }
         if(_loc4_.isDisabledForWearing)
         {
            _loc3_.selectPartIndex(_loc5_);
            _SafeStr_2452.openHabboClubAdWindow();
            return;
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.showPalettes(param1,_loc4_.colorLayerCount);
         }
         if(_SafeStr_2452 && _SafeStr_2452.figureData)
         {
            _SafeStr_2452.figureData.savePartData(param1,_loc4_.id,_loc3_.getSelectedColorIds(),true);
         }
      }
      
      public function selectColor(param1:String, param2:int, param3:int) : void
      {
         var _loc6_:AvatarEditorGridColorItem = null;
         var _loc5_:CategoryData = _SafeStr_3507[param1];
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:int = _loc5_.getCurrentColorIndex(param3);
         _loc5_.selectColorIndex(param2,param3);
         if(_SafeStr_2452 && _SafeStr_2452.figureData)
         {
            _loc6_ = _loc5_.getSelectedColor(param3);
            if(_loc6_.isDisabledForWearing)
            {
               _loc5_.selectColorIndex(_loc4_,param3);
               _SafeStr_2452.openHabboClubAdWindow();
               return;
            }
            _SafeStr_2452.figureData.savePartSetColourId(param1,_loc5_.getSelectedColorIds(),true);
         }
      }
      
      public function get controller() : HabboAvatarEditor
      {
         return _SafeStr_2452;
      }
      
      public function getWindowContainer() : _SafeCls_5959
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         if(!_SafeStr_6543)
         {
            return null;
         }
         return _SafeStr_6543.getWindowContainer();
      }
      
      public function getCategoryData(param1:String) : CategoryData
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         if(!_SafeStr_3507)
         {
            return null;
         }
         return _SafeStr_3507[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeCls_6310 = "_-q1t"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_3507 = "_-S1m"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
