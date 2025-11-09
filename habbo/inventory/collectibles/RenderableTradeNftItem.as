package com.sulake.habbo.inventory.collectibles
{
   import _SafePkg_1413._SafeCls_2029;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class RenderableTradeNftItem implements IProductDisplayInfo
   {
      
      private var _SafeStr_2448:_SafeCls_2029;
      
      public function RenderableTradeNftItem(param1:_SafeCls_2029)
      {
         super();
         _SafeStr_2448 = param1;
      }
      
      public function get item() : _SafeCls_2029
      {
         return _SafeStr_2448;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_2448.productTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_2448.itemTypeId;
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_2448.petFigureString;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_2448.figureSetIds;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2029 = "_-3m"
 * @identifier _SafePkg_1413 = "_-so"
 * @identifier _SafeStr_2448 = "_-zf"
 */
