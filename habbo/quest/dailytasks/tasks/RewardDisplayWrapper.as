package com.sulake.habbo.quest.dailytasks.tasks
{
   import _SafePkg_1483._SafeCls_2099;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class RewardDisplayWrapper implements IProductDisplayInfo
   {
      
      private var _SafeStr_8857:_SafeCls_2099;
      
      public function RewardDisplayWrapper(param1:_SafeCls_2099)
      {
         super();
         _SafeStr_8857 = param1;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_8857.productItemTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_8857.rewardTypeId;
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_8857.extraParams;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return new Vector.<int>();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2099 = "_-wu"
 * @identifier _SafePkg_1483 = "_-Bs"
 * @identifier _SafeStr_8857 = "_-xW"
 */
