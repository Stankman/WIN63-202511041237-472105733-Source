package com.sulake.habbo.inventory.events
{
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   public class HabboUnseenItemsUpdatedEvent extends Event
   {
      
      public static const _SafeStr_10434:String = "HUIUE_UNSEEN_ITEMS_CHANGED";
      
      private var _SafeStr_9528:int;
      
      private var _SafeStr_9130:Dictionary;
      
      public function HabboUnseenItemsUpdatedEvent(param1:Boolean = false, param2:Boolean = false)
      {
         super("HUIUE_UNSEEN_ITEMS_CHANGED");
         _SafeStr_9130 = new Dictionary();
      }
      
      public function setCategoryCount(param1:int, param2:int) : void
      {
         _SafeStr_9130[param1.toString()] = param2;
      }
      
      public function getCategoryCount(param1:int) : int
      {
         return _SafeStr_9130[param1.toString()];
      }
      
      public function set inventoryCount(param1:int) : void
      {
         _SafeStr_9528 = param1;
      }
      
      public function get inventoryCount() : int
      {
         return _SafeStr_9528;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9130 = "_-21"
 * @identifier _SafeStr_9528 = "_-H1Z"
 * @identifier _SafeStr_10434 = "_-O28"
 */
