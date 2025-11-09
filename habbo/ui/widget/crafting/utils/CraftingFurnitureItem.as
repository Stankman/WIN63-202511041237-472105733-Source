package com.sulake.habbo.ui.widget.crafting.utils
{
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import flash.events.EventDispatcher;
   
   public class CraftingFurnitureItem extends EventDispatcher
   {
      
      private var _SafeStr_3711:String;
      
      private var _SafeStr_2574:String;
      
      private var _SafeStr_6987:_SafeCls_5982;
      
      private var _SafeStr_7889:Vector.<int>;
      
      private var _SafeStr_8806:Vector.<int>;
      
      public function CraftingFurnitureItem(param1:String, param2:String, param3:_SafeCls_5982)
      {
         super();
         _SafeStr_3711 = param1;
         _SafeStr_2574 = param2;
         _SafeStr_6987 = param3;
         _SafeStr_7889 = new Vector.<int>(0);
         _SafeStr_8806 = new Vector.<int>(0);
      }
      
      public function get recipeCode() : String
      {
         return _SafeStr_3711;
      }
      
      public function get furnitureData() : _SafeCls_5982
      {
         return _SafeStr_6987;
      }
      
      public function get productCode() : String
      {
         return _SafeStr_2574;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_6987 ? _SafeStr_6987.id : -1;
      }
      
      public function get countInInventory() : int
      {
         return _SafeStr_7889 ? _SafeStr_7889.length : 0;
      }
      
      public function set inventoryIds(param1:Vector.<int>) : void
      {
         _SafeStr_7889 = param1;
      }
      
      public function getItemToMixer() : int
      {
         if(countInInventory == 0)
         {
            return 0;
         }
         var _loc1_:int = int(_SafeStr_7889.shift());
         _SafeStr_8806.push(_loc1_);
         return _loc1_;
      }
      
      public function returnItemToInventory(param1:int) : void
      {
         _SafeStr_7889.push(param1);
         _SafeStr_8806.splice(_SafeStr_8806.indexOf(param1),1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeStr_2574 = "_-32J"
 * @identifier _SafeStr_3711 = "_-zP"
 * @identifier _SafeStr_6987 = "_-v1w"
 * @identifier _SafeStr_7889 = "_-l3"
 * @identifier _SafeStr_8806 = "_-z1D"
 */
