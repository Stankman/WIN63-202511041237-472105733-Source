package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class TextAreaParam
   {
      
      private var _SafeStr_2160:int;
      
      private var _width:int;
      
      private var _SafeStr_9636:int;
      
      private var _SafeStr_9420:int;
      
      private var _maxCharacters:int;
      
      private var _SafeStr_9455:String;
      
      private var _SafeStr_6992:String;
      
      private var _SafeStr_9891:String;
      
      private var _SafeStr_8624:Boolean;
      
      public function TextAreaParam(param1:int, param2:int = -1, param3:int = -1, param4:int = -1, param5:int = 1000, param6:String = "", param7:String = null, param8:String = null, param9:Boolean = true)
      {
         super();
         _SafeStr_2160 = param1;
         _width = param2;
         _SafeStr_9636 = param3;
         _SafeStr_9420 = param4;
         _maxCharacters = param5;
         _SafeStr_9455 = param6;
         _SafeStr_6992 = param7;
         _SafeStr_9891 = param8;
         _SafeStr_8624 = param9;
      }
      
      public function get height() : int
      {
         return _SafeStr_2160;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get maxLines() : int
      {
         return _SafeStr_9636;
      }
      
      public function get maxCharactersPerLine() : int
      {
         return _SafeStr_9420;
      }
      
      public function get maxCharacters() : int
      {
         return _maxCharacters;
      }
      
      public function get initialText() : String
      {
         return _SafeStr_9455;
      }
      
      public function get placeholder() : String
      {
         return _SafeStr_6992;
      }
      
      public function get editable() : Boolean
      {
         return _SafeStr_8624;
      }
      
      public function get restrict() : String
      {
         return _SafeStr_9891;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_6992 = "_-w18"
 * @identifier _SafeStr_8624 = "_-S1h"
 * @identifier _SafeStr_9420 = "_-x0"
 * @identifier _SafeStr_9455 = "_-6Q"
 * @identifier _SafeStr_9636 = "_-B1l"
 * @identifier _SafeStr_9891 = "_-J1w"
 */
