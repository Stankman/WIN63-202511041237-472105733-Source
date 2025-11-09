package com.sulake.habbo.avatar.common
{
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_6039;
   import com.sulake.habbo.inventory._SafeCls_4308;
   
   public class CategoryData
   {
      
      private const MAX_PALETTES:int = 2;
      
      private var _SafeStr_6853:Array;
      
      private var _SafeStr_6962:Array;
      
      private var _SafeStr_7688:int = -1;
      
      private var _SafeStr_6849:Array;
      
      public function CategoryData(param1:Array, param2:Array)
      {
         super();
         _SafeStr_6853 = param1;
         _SafeStr_6962 = param2;
      }
      
      private static function defaultColorId(param1:Array, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:AvatarEditorGridColorItem = null;
         if(!param1 || param1.length == 0)
         {
            return -1;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1[_loc3_];
            if(_loc4_.partColor && _loc4_.partColor.clubLevel <= param2)
            {
               return _loc4_.partColor.id;
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6853)
         {
            for each(var _loc2_ in _SafeStr_6853)
            {
               _loc2_.dispose();
            }
            _SafeStr_6853 = null;
         }
         if(_SafeStr_6962)
         {
            for each(var _loc3_ in _SafeStr_6962 as Array)
            {
               if(_loc3_)
               {
                  for each(var _loc1_ in _loc3_)
                  {
                     _loc1_.dispose();
                  }
               }
            }
            _SafeStr_6962 = null;
         }
         _SafeStr_7688 = -1;
         _SafeStr_6849 = null;
      }
      
      public function selectPartId(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:AvatarEditorGridPartItem = null;
         if(!_SafeStr_6853)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6853.length)
         {
            _loc2_ = _SafeStr_6853[_loc3_];
            if(_loc2_.id == param1)
            {
               selectPartIndex(_loc3_);
               return;
            }
            _loc3_++;
         }
      }
      
      public function selectColorIds(param1:Array) : void
      {
         if(!_SafeStr_6962)
         {
            return;
         }
         if(!param1)
         {
            return;
         }
         _SafeStr_6849 = new Array(param1.length);
         var _loc7_:int = 0;
         while(0 < _SafeStr_6962.length)
         {
            var _loc5_:Array = getPalette(0);
            if(_loc5_)
            {
               if(param1.length > 0)
               {
                  var _loc3_:int = int(param1[0]);
               }
               else
               {
                  var _loc2_:AvatarEditorGridColorItem = null[0] as AvatarEditorGridColorItem;
               }
               var _loc4_:int = 0;
               while(0 < null.length)
               {
                  var _loc6_:AvatarEditorGridColorItem = null[0] as AvatarEditorGridColorItem;
                  if(_loc6_.partColor.id == 0)
                  {
                     _SafeStr_6849[0] = 0;
                     null.isSelected = true;
                  }
                  else
                  {
                     null.isSelected = false;
                  }
                  _loc4_++;
               }
            }
            _loc7_++;
         }
         updatePartColors();
      }
      
      public function selectPartIndex(param1:int) : AvatarEditorGridPartItem
      {
         var _loc2_:AvatarEditorGridPartItem = null;
         var _loc3_:AvatarEditorGridPartItem = null;
         if(!_SafeStr_6853)
         {
            return null;
         }
         if(_SafeStr_7688 >= 0 && _SafeStr_6853.length > _SafeStr_7688)
         {
            _loc2_ = _SafeStr_6853[_SafeStr_7688];
            if(_loc2_)
            {
               _loc2_.isSelected = false;
            }
         }
         if(_SafeStr_6853.length > param1)
         {
            _loc3_ = _SafeStr_6853[param1] as AvatarEditorGridPartItem;
            if(_loc3_)
            {
               _loc3_.isSelected = true;
               _SafeStr_7688 = param1;
               return _loc3_;
            }
         }
         return null;
      }
      
      public function selectColorIndex(param1:int, param2:int) : AvatarEditorGridColorItem
      {
         var _loc4_:Array = getPalette(param2);
         if(!_loc4_)
         {
            return null;
         }
         if(_loc4_.length <= param1)
         {
            return null;
         }
         deselectColorIndex(_SafeStr_6849[param2],param2);
         _SafeStr_6849[param2] = param1;
         var _loc3_:AvatarEditorGridColorItem = _loc4_[param1] as AvatarEditorGridColorItem;
         if(!_loc3_)
         {
            return null;
         }
         _loc3_.isSelected = true;
         updatePartColors();
         return _loc3_;
      }
      
      public function getCurrentColorIndex(param1:int) : int
      {
         return _SafeStr_6849[param1];
      }
      
      private function deselectColorIndex(param1:int, param2:int) : void
      {
         var _loc4_:Array = getPalette(param2);
         if(!_loc4_)
         {
            return;
         }
         if(_loc4_.length <= param1)
         {
            return;
         }
         var _loc3_:AvatarEditorGridColorItem = _loc4_[param1] as AvatarEditorGridColorItem;
         if(!_loc3_)
         {
            return;
         }
         _loc3_.isSelected = false;
      }
      
      public function getSelectedColorIds() : Array
      {
         var _loc8_:int = 0;
         var _loc7_:Array = null;
         if(!_SafeStr_6849 || _SafeStr_6849.length == 0)
         {
            return null;
         }
         if(!_SafeStr_6962 || _SafeStr_6962.length == 0)
         {
            return null;
         }
         var _loc4_:Array = _SafeStr_6962[0] as Array;
         if(!_loc4_ || _loc4_.length == 0)
         {
            return null;
         }
         var _loc3_:AvatarEditorGridColorItem = _loc4_[0] as AvatarEditorGridColorItem;
         if(!_loc3_ || !_loc3_.partColor)
         {
            return null;
         }
         var _loc1_:int = _loc3_.partColor.id;
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _SafeStr_6849.length)
         {
            _loc7_ = _SafeStr_6962[_loc8_];
            if(!(!_loc7_ || _loc7_.length <= _loc8_))
            {
               if(_loc7_.length > _SafeStr_6849[_loc8_])
               {
                  var _loc5_:AvatarEditorGridColorItem = _loc7_[_SafeStr_6849[_loc8_]] as AvatarEditorGridColorItem;
                  if(_loc5_ && null.partColor)
                  {
                     _loc2_.push(null.partColor.id);
                  }
                  else
                  {
                     _loc2_.push(_loc1_);
                  }
               }
               else
               {
                  _loc2_.push(_loc1_);
               }
            }
            _loc8_++;
         }
         var _loc6_:AvatarEditorGridPartItem = getCurrentPart();
         if(!_loc6_)
         {
            return null;
         }
         return _loc2_.slice(0,Math.max(_loc6_.colorLayerCount,1));
      }
      
      private function getSelectedColors() : Array
      {
         var _loc3_:AvatarEditorGridColorItem = null;
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6849.length)
         {
            _loc3_ = getSelectedColor(_loc2_);
            if(_loc3_)
            {
               _loc1_.push(_loc3_.partColor);
            }
            else
            {
               _loc1_.push(null);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getSelectedColor(param1:int) : AvatarEditorGridColorItem
      {
         var _loc2_:Array = getPalette(param1);
         if(!_loc2_ || _loc2_.length <= _SafeStr_6849[param1])
         {
            return null;
         }
         return _loc2_[_SafeStr_6849[param1]] as AvatarEditorGridColorItem;
      }
      
      public function getCurrentColorId(param1:int) : int
      {
         var _loc2_:AvatarEditorGridColorItem = getSelectedColor(param1);
         if(_loc2_ && _loc2_.partColor)
         {
            return _loc2_.partColor.id;
         }
         return 0;
      }
      
      public function get parts() : Array
      {
         return _SafeStr_6853;
      }
      
      public function getPalette(param1:int) : Array
      {
         if(!_SafeStr_6849)
         {
            return null;
         }
         if(!_SafeStr_6962)
         {
            return null;
         }
         if(_SafeStr_6962.length <= param1)
         {
            return null;
         }
         return _SafeStr_6962[param1] as Array;
      }
      
      public function getCurrentPart() : AvatarEditorGridPartItem
      {
         return _SafeStr_6853[_SafeStr_7688] as AvatarEditorGridPartItem;
      }
      
      private function updatePartColors() : void
      {
         var _loc2_:Array = getSelectedColors();
         for each(var _loc1_ in _SafeStr_6853)
         {
            if(_loc1_)
            {
               _loc1_.colors = _loc2_;
            }
         }
      }
      
      public function hasClubSelectionsOverLevel(param1:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc8_:IPartColor = null;
         var _loc2_:_SafeCls_6039 = null;
         var _loc5_:Boolean = false;
         var _loc7_:Array = getSelectedColors();
         if(_loc7_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               _loc8_ = _loc7_[_loc6_];
               if(_loc8_ != null && _loc8_.clubLevel > param1)
               {
                  _loc5_ = true;
               }
               _loc6_++;
            }
         }
         var _loc3_:Boolean = false;
         var _loc4_:AvatarEditorGridPartItem = getCurrentPart();
         if(_loc4_ != null && _loc4_.partSet)
         {
            _loc2_ = _loc4_.partSet;
            if(_loc2_ != null && _loc2_.clubLevel > param1)
            {
               _loc3_ = true;
            }
         }
         return _loc5_ || _loc3_;
      }
      
      public function hasInvalidSellableItems(param1:_SafeCls_4308) : Boolean
      {
         var _loc2_:_SafeCls_6039 = null;
         var _loc3_:Boolean = false;
         var _loc4_:AvatarEditorGridPartItem = getCurrentPart();
         if(_loc4_ != null && _loc4_.partSet)
         {
            _loc2_ = _loc4_.partSet;
            if(_loc2_ != null && _loc2_.isSellable && !param1.hasFigureSetIdInInventory(_loc2_.id))
            {
               _loc3_ = true;
            }
         }
         return _loc3_;
      }
      
      public function stripClubItemsOverLevel(param1:int) : Boolean
      {
         var _loc3_:_SafeCls_6039 = null;
         var _loc2_:AvatarEditorGridPartItem = null;
         var _loc4_:AvatarEditorGridPartItem = getCurrentPart();
         if(_loc4_ && _loc4_.partSet)
         {
            _loc3_ = _loc4_.partSet;
            if(_loc3_.clubLevel > param1)
            {
               _loc2_ = selectPartIndex(0);
               if(_loc2_ != null && _loc2_.partSet == null)
               {
                  selectPartIndex(1);
               }
               return true;
            }
         }
         return false;
      }
      
      public function stripClubColorsOverLevel(param1:int) : Boolean
      {
         var _loc5_:int = 0;
         var _loc8_:IPartColor = null;
         var _loc4_:Array = [];
         var _loc7_:Array = getSelectedColors();
         var _loc6_:Array = getPalette(0);
         var _loc3_:int = defaultColorId(_loc6_,param1);
         if(_loc3_ == -1)
         {
            return false;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            _loc8_ = _loc7_[_loc5_];
            if(_loc8_ == null)
            {
               _loc4_.push(_loc3_);
               var _loc2_:Boolean = true;
            }
            else if(_loc8_.clubLevel > param1)
            {
               _loc4_.push(_loc3_);
               _loc2_ = true;
            }
            else
            {
               _loc4_.push(_loc8_.id);
            }
            _loc5_++;
         }
         return false;
      }
      
      public function stripInvalidSellableItems(param1:_SafeCls_4308) : Boolean
      {
         var _loc3_:_SafeCls_6039 = null;
         var _loc2_:AvatarEditorGridPartItem = null;
         var _loc4_:AvatarEditorGridPartItem = getCurrentPart();
         if(_loc4_ && _loc4_.partSet)
         {
            _loc3_ = _loc4_.partSet;
            if(_loc3_.isSellable && !param1.hasFigureSetIdInInventory(_loc3_.id))
            {
               _loc2_ = selectPartIndex(0);
               if(_loc2_ != null && _loc2_.partSet == null)
               {
                  selectPartIndex(1);
               }
               return true;
            }
         }
         return false;
      }
      
      public function get selectedPartIndex() : int
      {
         return _SafeStr_7688;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_6039 = "_-BW"
 * @identifier _SafeStr_6849 = "_-NW"
 * @identifier _SafeStr_6853 = "_-fE"
 * @identifier _SafeStr_6962 = "_-92M"
 * @identifier _SafeStr_7688 = "_-Q1a"
 */
