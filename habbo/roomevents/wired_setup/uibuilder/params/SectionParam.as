package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   
   public class SectionParam
   {
      
      public static var _SafeStr_10179:int = 0;
      
      public static var _SafeStr_10192:int = 1;
      
      public static var _SafeStr_10233:int = 2;
      
      public static var DEFAULT:SectionParam = new SectionParam(null,0);
      
      public static var COLLAPSED:SectionParam = new SectionParam(null,1);
      
      public static var _SafeStr_8521:SectionParam = new SectionParam(null,2);
      
      private var _SafeStr_9384:Array = [];
      
      private var _SafeStr_8987:int;
      
      private var _SafeStr_9052:SourceTypeSelectorParam;
      
      private var _headerOptionLeft:WiredUIPreset;
      
      public function SectionParam(param1:SourceTypeSelectorParam = null, param2:int = 0, param3:WiredUIPreset = null)
      {
         super();
         _SafeStr_8987 = param2;
         _SafeStr_9052 = param1;
         _headerOptionLeft = param3;
      }
      
      public function get expandMode() : int
      {
         return _SafeStr_8987;
      }
      
      public function get sourceTypeSelectorParam() : SourceTypeSelectorParam
      {
         return _SafeStr_9052;
      }
      
      public function set expandMode(param1:int) : void
      {
         _SafeStr_8987 = param1;
      }
      
      public function set sourceTypeSelectorParam(param1:SourceTypeSelectorParam) : void
      {
         _SafeStr_9052 = param1;
      }
      
      public function addHeaderOption(param1:WiredUIPreset) : void
      {
         _SafeStr_9384.push(param1);
      }
      
      public function get miscHeaderOptions() : Array
      {
         return _SafeStr_9384;
      }
      
      public function get headerOptionLeft() : WiredUIPreset
      {
         return _headerOptionLeft;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8521 = "_-wN"
 * @identifier _SafeStr_8987 = "_-c1K"
 * @identifier _SafeStr_9052 = "_-s1P"
 * @identifier _SafeStr_9384 = "_-G2W"
 * @identifier _SafeStr_10179 = "_-m1g"
 * @identifier _SafeStr_10192 = "_-d1V"
 * @identifier _SafeStr_10233 = "_-52P"
 */
