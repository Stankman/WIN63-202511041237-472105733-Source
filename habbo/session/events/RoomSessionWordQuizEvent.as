package com.sulake.habbo.session.events
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.session.IRoomSession;
   import flash.utils.Dictionary;
   
   public class RoomSessionWordQuizEvent extends RoomSessionEvent
   {
      
      public static const _SafeStr_10195:String = "RWPUW_NEW_QUESTION";
      
      public static const FINISHED:String = "RWPUW_QUESION_FINSIHED";
      
      public static const _SafeStr_10194:String = "RWPUW_QUESTION_ANSWERED";
      
      private var _SafeStr_2485:int = -1;
      
      private var _SafeStr_2514:String = null;
      
      private var _SafeStr_2665:int = -1;
      
      private var _SafeStr_2653:int = -1;
      
      private var _SafeStr_2567:int = -1;
      
      private var _SafeStr_2162:Dictionary = null;
      
      private var _SafeStr_2533:int = -1;
      
      private var _value:String;
      
      private var _SafeStr_2477:_SafeCls_58;
      
      public function RoomSessionWordQuizEvent(param1:String, param2:IRoomSession, param3:int = -1)
      {
         _SafeStr_2485 = param3;
         super(param1,param2);
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get pollType() : String
      {
         return _SafeStr_2514;
      }
      
      public function set pollType(param1:String) : void
      {
         _SafeStr_2514 = param1;
      }
      
      public function get pollId() : int
      {
         return _SafeStr_2665;
      }
      
      public function set pollId(param1:int) : void
      {
         _SafeStr_2665 = param1;
      }
      
      public function get questionId() : int
      {
         return _SafeStr_2653;
      }
      
      public function set questionId(param1:int) : void
      {
         _SafeStr_2653 = param1;
      }
      
      public function get duration() : int
      {
         return _SafeStr_2567;
      }
      
      public function set duration(param1:int) : void
      {
         _SafeStr_2567 = param1;
      }
      
      public function get question() : Dictionary
      {
         return _SafeStr_2162;
      }
      
      public function set question(param1:Dictionary) : void
      {
         _SafeStr_2162 = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function set userId(param1:int) : void
      {
         _SafeStr_2533 = param1;
      }
      
      public function get value() : String
      {
         return _value;
      }
      
      public function set value(param1:String) : void
      {
         _value = param1;
      }
      
      public function get answerCounts() : _SafeCls_58
      {
         return _SafeStr_2477;
      }
      
      public function set answerCounts(param1:_SafeCls_58) : void
      {
         _SafeStr_2477 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2162 = "_-K13"
 * @identifier _SafeStr_2477 = "_-x1J"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2514 = "_-TU"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2567 = "_-Ji"
 * @identifier _SafeStr_2653 = "_-A2g"
 * @identifier _SafeStr_2665 = "_-M29"
 * @identifier _SafeStr_10194 = "_-Gq"
 * @identifier _SafeStr_10195 = "_-H1e"
 */
