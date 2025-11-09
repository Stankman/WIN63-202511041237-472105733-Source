package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetPollMessage extends RoomWidgetMessage
   {
      
      public static const START:String = "RWPM_START";
      
      public static const REJECT:String = "RWPM_REJECT";
      
      public static const ANSWER:String = "RWPM_ANSWER";
      
      private var _SafeStr_2485:int = -1;
      
      private var _SafeStr_2653:int = 0;
      
      private var _answers:Array = null;
      
      public function RoomWidgetPollMessage(param1:String, param2:int)
      {
         _SafeStr_2485 = param2;
         super(param1);
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get questionId() : int
      {
         return _SafeStr_2653;
      }
      
      public function set questionId(param1:int) : void
      {
         _SafeStr_2653 = param1;
      }
      
      public function get answers() : Array
      {
         return _answers;
      }
      
      public function set answers(param1:Array) : void
      {
         _answers = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2653 = "_-A2g"
 */
