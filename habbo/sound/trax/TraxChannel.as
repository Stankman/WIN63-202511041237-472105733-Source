package com.sulake.habbo.sound.trax
{
   public class TraxChannel
   {
      
      private var _SafeStr_2485:int;
      
      private var _items:Array;
      
      public function TraxChannel(param1:int)
      {
         super();
         _SafeStr_2485 = param1;
         _items = [];
      }
      
      public function get itemCount() : int
      {
         return _items.length;
      }
      
      public function addChannelItem(param1:TraxChannelItem) : void
      {
         _items.push(param1);
      }
      
      public function getItem(param1:int) : TraxChannelItem
      {
         return _items[param1] as TraxChannelItem;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 */
