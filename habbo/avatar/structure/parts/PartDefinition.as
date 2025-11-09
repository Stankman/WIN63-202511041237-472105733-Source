package com.sulake.habbo.avatar.structure.parts
{
   public class PartDefinition
   {
      
      private var _SafeStr_10072:String;
      
      private var _SafeStr_8754:String;
      
      private var _SafeStr_9839:String;
      
      private var _SafeStr_8815:Boolean;
      
      private var _SafeStr_9339:int = -1;
      
      public function PartDefinition(param1:XML)
      {
         super();
         _SafeStr_10072 = String(param1["set-type"]);
         _SafeStr_8754 = String(param1["flipped-set-type"]);
         _SafeStr_9839 = String(param1["remove-set-type"]);
         _SafeStr_8815 = false;
      }
      
      public function hasStaticId() : Boolean
      {
         return _SafeStr_9339 >= 0;
      }
      
      public function get staticId() : int
      {
         return _SafeStr_9339;
      }
      
      public function set staticId(param1:int) : void
      {
         _SafeStr_9339 = param1;
      }
      
      public function get setType() : String
      {
         return _SafeStr_10072;
      }
      
      public function get flippedSetType() : String
      {
         return _SafeStr_8754;
      }
      
      public function get removeSetType() : String
      {
         return _SafeStr_9839;
      }
      
      public function get appendToFigure() : Boolean
      {
         return _SafeStr_8815;
      }
      
      public function set appendToFigure(param1:Boolean) : void
      {
         _SafeStr_8815 = param1;
      }
      
      public function set flippedSetType(param1:String) : void
      {
         _SafeStr_8754 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8754 = "_-N2N"
 * @identifier _SafeStr_8815 = "_-v1K"
 * @identifier _SafeStr_9339 = "_-22k"
 * @identifier _SafeStr_9839 = "_-4r"
 * @identifier _SafeStr_10072 = "_-fr"
 */
