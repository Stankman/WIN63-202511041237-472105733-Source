package com.sulake.habbo.roomevents.wired_setup
{
   public class ClipboardWiredEntry
   {
      
      private var _intParams:Array;
      
      private var _SafeStr_2373:String;
      
      private var _SafeStr_2421:Array;
      
      private var _SafeStr_2409:Array;
      
      private var _stuffIds2:Array;
      
      private var _SafeStr_2483:Array;
      
      private var _SafeStr_2428:Array;
      
      private var _SafeStr_2771:int = 0;
      
      private var _SafeStr_2792:int = 0;
      
      private var _SafeStr_2581:Boolean = false;
      
      private var _SafeStr_2725:Boolean = false;
      
      public function ClipboardWiredEntry(param1:Array, param2:String, param3:Array, param4:Array, param5:Array, param6:Array, param7:Array)
      {
         super();
         _intParams = param1;
         _SafeStr_2373 = param2;
         _SafeStr_2421 = param3;
         _SafeStr_2409 = param4;
         _stuffIds2 = param5;
         _SafeStr_2483 = param6;
         _SafeStr_2428 = param7;
      }
      
      public function get intParams() : Array
      {
         return _intParams;
      }
      
      public function get stringParam() : String
      {
         return _SafeStr_2373;
      }
      
      public function get variableIds() : Array
      {
         return _SafeStr_2421;
      }
      
      public function get stuffIds() : Array
      {
         return _SafeStr_2409;
      }
      
      public function get stuffIds2() : Array
      {
         return _stuffIds2;
      }
      
      public function get furniSourceTypes() : Array
      {
         return _SafeStr_2483;
      }
      
      public function get userSourceTypes() : Array
      {
         return _SafeStr_2428;
      }
      
      public function get delayInPulses() : int
      {
         return _SafeStr_2771;
      }
      
      public function get quantifierCode() : int
      {
         return _SafeStr_2792;
      }
      
      public function get isFilter() : Boolean
      {
         return _SafeStr_2581;
      }
      
      public function get isInvert() : Boolean
      {
         return _SafeStr_2725;
      }
      
      public function set delayInPulses(param1:int) : void
      {
         _SafeStr_2771 = param1;
      }
      
      public function set quantifierCode(param1:int) : void
      {
         _SafeStr_2792 = param1;
      }
      
      public function set isFilter(param1:Boolean) : void
      {
         _SafeStr_2581 = param1;
      }
      
      public function set isInvert(param1:Boolean) : void
      {
         _SafeStr_2725 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2373 = "_-22Q"
 * @identifier _SafeStr_2409 = "_-gj"
 * @identifier _SafeStr_2421 = "_-e9"
 * @identifier _SafeStr_2428 = "_-r1R"
 * @identifier _SafeStr_2483 = "_-Qh"
 * @identifier _SafeStr_2581 = "_-82j"
 * @identifier _SafeStr_2725 = "_-pz"
 * @identifier _SafeStr_2771 = "_-X1c"
 * @identifier _SafeStr_2792 = "_-F1G"
 */
