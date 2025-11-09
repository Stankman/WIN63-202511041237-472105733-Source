package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class TextInputParam
   {
      
      public static var DEFAULT:TextInputParam = new TextInputParam();
      
      private var _SafeStr_9455:String;
      
      private var _maxCharacters:int;
      
      private var _SafeStr_6992:String;
      
      private var _width:int;
      
      private var _SafeStr_9891:String;
      
      private var _SafeStr_8624:Boolean;
      
      public function TextInputParam(param1:String = "", param2:int = 1000, param3:String = null, param4:int = -1, param5:String = null, param6:Boolean = true)
      {
         super();
         _SafeStr_9455 = param1;
         _maxCharacters = param2;
         _SafeStr_6992 = param3;
         _width = param4;
         _SafeStr_9891 = param5;
         _SafeStr_8624 = param6;
      }
      
      public function get initialText() : String
      {
         return _SafeStr_9455;
      }
      
      public function get maxCharacters() : int
      {
         return _maxCharacters;
      }
      
      public function get placeholder() : String
      {
         return _SafeStr_6992;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get restrict() : String
      {
         return _SafeStr_9891;
      }
      
      public function get editable() : Boolean
      {
         return _SafeStr_8624;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6992 = "_-w18"
 * @identifier _SafeStr_8624 = "_-S1h"
 * @identifier _SafeStr_9455 = "_-6Q"
 * @identifier _SafeStr_9891 = "_-J1w"
 */
