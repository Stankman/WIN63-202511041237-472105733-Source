package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class TextParam
   {
      
      public static const NO_COLOR_OVERRIDE:uint = 0;
      
      public static const MODE_STRETCH:int = 0;
      
      public static const MODE_MULTILINE:int = 1;
      
      public static const MODE_OVERFLOW:int = 2;
      
      public static const DEFAULT:TextParam = new TextParam(1,false);
      
      private var _SafeStr_3705:int;
      
      private var _SafeStr_9960:Boolean;
      
      private var _SafeStr_9636:int;
      
      private var _SafeStr_10077:Boolean;
      
      private var _SafeStr_9066:String;
      
      private var _SafeStr_9837:int = -1;
      
      private var _textColor:uint = 0;
      
      public function TextParam(param1:int, param2:Boolean = false, param3:int = 0, param4:Boolean = false, param5:String = null)
      {
         super();
         _SafeStr_3705 = param1;
         _SafeStr_9960 = param2;
         _SafeStr_9636 = param3;
         _SafeStr_10077 = param4;
         _SafeStr_9066 = param5;
      }
      
      public function get mode() : int
      {
         return _SafeStr_3705;
      }
      
      public function get bold() : Boolean
      {
         return _SafeStr_9960;
      }
      
      public function get maxLines() : int
      {
         return _SafeStr_9636;
      }
      
      public function get underline() : Boolean
      {
         return _SafeStr_10077;
      }
      
      public function get alignment() : String
      {
         return _SafeStr_9066;
      }
      
      public function get fontSize() : int
      {
         return _SafeStr_9837;
      }
      
      public function set fontSize(param1:int) : void
      {
         _SafeStr_9837 = param1;
      }
      
      public function get textColor() : uint
      {
         return _textColor;
      }
      
      public function set textColor(param1:uint) : void
      {
         _textColor = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3705 = "_-T2"
 * @identifier _SafeStr_9066 = "_-jj"
 * @identifier _SafeStr_9636 = "_-B1l"
 * @identifier _SafeStr_9837 = "_-HJ"
 * @identifier _SafeStr_9960 = "_-JU"
 * @identifier _SafeStr_10077 = "_-E1F"
 */
