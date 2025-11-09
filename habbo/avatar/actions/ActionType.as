package com.sulake.habbo.avatar.actions
{
   public class ActionType
   {
      
      private var _SafeStr_2485:int;
      
      private var _value:int;
      
      private var _SafeStr_8025:Array = [];
      
      private var _SafeStr_8442:Boolean = true;
      
      private var _SafeStr_8790:Boolean = true;
      
      public function ActionType(param1:XML)
      {
         super();
         _SafeStr_2485 = parseInt(param1.@value);
         _value = parseInt(param1.@value);
         var _loc3_:String = String(param1.@prevents);
         if(_loc3_ != "")
         {
            _SafeStr_8025 = _loc3_.split(",");
         }
         _SafeStr_8442 = String(param1.@preventheadturn) == "true";
         var _loc2_:String = String(param1.@animated);
         if(_loc2_ == "")
         {
            _SafeStr_8790 = true;
         }
         else
         {
            _SafeStr_8790 = _loc2_ == "true";
         }
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get value() : int
      {
         return _value;
      }
      
      public function get prevents() : Array
      {
         return _SafeStr_8025;
      }
      
      public function get preventHeadTurn() : Boolean
      {
         return _SafeStr_8442;
      }
      
      public function get isAnimated() : Boolean
      {
         return _SafeStr_8790;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_8025 = "_-21W"
 * @identifier _SafeStr_8442 = "_-g1m"
 * @identifier _SafeStr_8790 = "_-Z1E"
 */
