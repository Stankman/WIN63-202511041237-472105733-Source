package com.sulake.habbo.catalog.collectibles.renderer.model
{
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2006;
   
   public class BaseItemWrapper implements IRenderableCollectibleItem
   {
      
      private var _SafeStr_8181:_SafeCls_2006;
      
      public function BaseItemWrapper(param1:_SafeCls_2006)
      {
         super();
         _SafeStr_8181 = param1;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_8181.productTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_8181.itemTypeId;
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_8181.petFigureString;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_8181.figureSetIds;
      }
      
      public function get baseItem() : _SafeCls_2006
      {
         return _SafeStr_8181;
      }
      
      public function get amount() : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeStr_8181 = "_-w1K"
 */
