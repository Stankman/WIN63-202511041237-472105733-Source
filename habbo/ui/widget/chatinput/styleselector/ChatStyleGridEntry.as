package com.sulake.habbo.ui.widget.chatinput.styleselector
{
   import flash.display.BitmapData;
   
   public class ChatStyleGridEntry
   {
      
      private var _SafeStr_2485:int;
      
      private var _bitmap:BitmapData;
      
      public function ChatStyleGridEntry(param1:int, param2:BitmapData)
      {
         super();
         _SafeStr_2485 = param1;
         _bitmap = param2;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get bitmap() : BitmapData
      {
         return _bitmap;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 */
