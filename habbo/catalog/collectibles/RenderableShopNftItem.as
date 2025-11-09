package com.sulake.habbo.catalog.collectibles
{
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2006;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class RenderableShopNftItem implements IProductDisplayInfo
   {
      
      private var _SafeStr_2448:_SafeCls_2006;
      
      public function RenderableShopNftItem(param1:_SafeCls_2006)
      {
         super();
         _SafeStr_2448 = param1;
      }
      
      public function get item() : _SafeCls_2006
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
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeStr_2448 = "_-zf"
 */
