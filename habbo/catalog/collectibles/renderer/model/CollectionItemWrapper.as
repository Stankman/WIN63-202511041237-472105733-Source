package com.sulake.habbo.catalog.collectibles.renderer.model
{
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2120;
   
   public class CollectionItemWrapper implements IRenderableCollectibleItem
   {
      
      private var _SafeStr_7888:_SafeCls_2120;
      
      public function CollectionItemWrapper(param1:_SafeCls_2120)
      {
         super();
         _SafeStr_7888 = param1;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_7888.productTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_7888.itemTypeId;
      }
      
      public function get amount() : int
      {
         return _SafeStr_7888.amount;
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_7888.petFigureString;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_7888.figureSetIds;
      }
      
      public function get collectionItem() : _SafeCls_2120
      {
         return _SafeStr_7888;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2120 = "_-o1z"
 * @identifier _SafeStr_7888 = "_-q1E"
 */
