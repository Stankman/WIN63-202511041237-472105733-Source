package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPollEvent extends RoomSessionEvent
   {
      
      public static const OFFER:String = "RSPE_POLL_OFFER";
      
      public static const ERROR:String = "RSPE_POLL_ERROR";
      
      public static const CONTENT:String = "RSPE_POLL_CONTENT";
      
      private var _SafeStr_2485:int = -1;
      
      private var _headline:String;
      
      private var _SafeStr_2726:String;
      
      private var _SafeStr_2464:int = 0;
      
      private var _startMessage:String = "";
      
      private var _endMessage:String = "";
      
      private var _questionArray:Array = null;
      
      private var _SafeStr_3506:Boolean = false;
      
      public function RoomSessionPollEvent(param1:String, param2:IRoomSession, param3:int)
      {
         _SafeStr_2485 = param3;
         super(param1,param2);
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get headline() : String
      {
         return _headline;
      }
      
      public function set headline(param1:String) : void
      {
         _headline = param1;
      }
      
      public function get summary() : String
      {
         return _SafeStr_2726;
      }
      
      public function set summary(param1:String) : void
      {
         _SafeStr_2726 = param1;
      }
      
      public function get numQuestions() : int
      {
         return _SafeStr_2464;
      }
      
      public function set numQuestions(param1:int) : void
      {
         _SafeStr_2464 = param1;
      }
      
      public function get startMessage() : String
      {
         return _startMessage;
      }
      
      public function set startMessage(param1:String) : void
      {
         _startMessage = param1;
      }
      
      public function get endMessage() : String
      {
         return _endMessage;
      }
      
      public function set endMessage(param1:String) : void
      {
         _endMessage = param1;
      }
      
      public function get questionArray() : Array
      {
         return _questionArray;
      }
      
      public function set questionArray(param1:Array) : void
      {
         _questionArray = param1;
      }
      
      public function get npsPoll() : Boolean
      {
         return _SafeStr_3506;
      }
      
      public function set npsPoll(param1:Boolean) : void
      {
         _SafeStr_3506 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2464 = "_-p5"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2726 = "_-vh"
 * @identifier _SafeStr_3506 = "_-zM"
 */
