package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetOpenInventoryMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10885:String = "RWGOI_MESSAGE_OPEN_INVENTORY";
      
      public static const INVENTORY_EFFECTS:String = "inventory_effects";
      
      public static const INVENTORY_BADGES:String = "inventory_badges";
      
      public static const INVENTORY_CLOTHES:String = "inventory_clothes";
      
      public static const INVENTORY_FURNITURE:String = "inventory_furniture";
      
      private var _SafeStr_9611:String;
      
      public function RoomWidgetOpenInventoryMessage(param1:String)
      {
         super("RWGOI_MESSAGE_OPEN_INVENTORY");
         _SafeStr_9611 = param1;
      }
      
      public function get inventoryType() : String
      {
         return _SafeStr_9611;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9611 = "_-b1T"
 * @identifier _SafeStr_10885 = "_-N1F"
 */
