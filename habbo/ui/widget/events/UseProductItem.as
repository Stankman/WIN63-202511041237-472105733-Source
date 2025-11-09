package com.sulake.habbo.ui.widget.events
{
   public class UseProductItem
   {
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2537:int;
      
      private var _name:String;
      
      private var _SafeStr_8627:int;
      
      private var _SafeStr_8095:int;
      
      private var _SafeStr_9869:int;
      
      private var _SafeStr_9972:Boolean;
      
      public function UseProductItem(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int = -1, param7:Boolean = false)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2537 = param2;
         _name = param3;
         _SafeStr_8627 = param4;
         _SafeStr_8095 = param5;
         _SafeStr_9869 = param6;
         _SafeStr_9972 = param7;
      }
      
      public function dispose() : void
      {
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get requestRoomObjectId() : int
      {
         return _SafeStr_8627;
      }
      
      public function get targetRoomObjectId() : int
      {
         return _SafeStr_8095;
      }
      
      public function get requestInventoryStripId() : int
      {
         return _SafeStr_9869;
      }
      
      public function get replace() : Boolean
      {
         return _SafeStr_9972;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_8095 = "_-114"
 * @identifier _SafeStr_8627 = "_-Jq"
 * @identifier _SafeStr_9869 = "_-mL"
 * @identifier _SafeStr_9972 = "_-Ut"
 */
