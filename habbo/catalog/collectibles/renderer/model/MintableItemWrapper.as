package com.sulake.habbo.catalog.collectibles.renderer.model
{
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1980;
   
   public class MintableItemWrapper implements IRenderableCollectibleItem
   {
      
      private var _SafeStr_8740:_SafeCls_1980;
      
      private var _amount:int;
      
      public function MintableItemWrapper(param1:_SafeCls_1980, param2:int)
      {
         super();
         _SafeStr_8740 = param1;
         _amount = param2;
      }
      
      public function get productTypeId() : int
      {
         switch(_SafeStr_8740.itemType)
         {
            case "i":
               return 0;
            case "s":
               return 1;
            case "cl":
               return 11;
            default:
               return -1;
         }
      }
      
      public function get itemTypeId() : String
      {
         return String(_SafeStr_8740.itemTypeId);
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function set amount(param1:int) : void
      {
         _amount = param1;
      }
      
      public function get petFigureString() : String
      {
         return "";
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return new Vector.<int>();
      }
      
      public function get productItem() : _SafeCls_1980
      {
         return _SafeStr_8740;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1980 = "_-D1a"
 * @identifier _SafeStr_8740 = "_-pw"
 */
