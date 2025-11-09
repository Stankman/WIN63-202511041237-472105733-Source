package com.sulake.habbo.messenger
{
   import flash.utils.getTimer;
   
   public class ChatEntry
   {
      
      public static const TYPE_OWN_CHAT:int = 1;
      
      public static const TYPE_OTHER_CHAT:int = 2;
      
      public static const _SafeStr_10867:int = 3;
      
      public static const TYPE_INFO:int = 4;
      
      public static const _SafeStr_10847:int = 5;
      
      private var _SafeStr_2391:int;
      
      private var _SafeStr_3769:int;
      
      private var _SafeStr_2512:String;
      
      private var _SafeStr_3347:int;
      
      private var _clientReceiveTime:int;
      
      private var _SafeStr_8636:int;
      
      private var _SafeStr_2652:String;
      
      private var _SafeStr_3130:int;
      
      private var _senderName:String;
      
      private var _SafeStr_3360:String;
      
      public function ChatEntry(param1:int, param2:int, param3:String, param4:int, param5:int = 0, param6:String = null, param7:String = null, param8:String = "", param9:int = 0)
      {
         super();
         _SafeStr_2391 = param1;
         _SafeStr_3769 = param2;
         _SafeStr_2512 = param3;
         _SafeStr_3347 = param4;
         _clientReceiveTime = getTimer();
         _SafeStr_8636 = param9;
         _SafeStr_2652 = param8;
         _SafeStr_3130 = param5;
         _senderName = param6;
         _SafeStr_3360 = param7;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get chatId() : int
      {
         return _SafeStr_3769;
      }
      
      public function get message() : String
      {
         return _SafeStr_2512;
      }
      
      public function get secondsSinceSent() : int
      {
         var _loc1_:int = (getTimer() - _clientReceiveTime) / 1000;
         return _SafeStr_3347 + _loc1_;
      }
      
      public function sentTimeStamp() : Number
      {
         return new Date().getTime() - secondsSinceSent * 1000;
      }
      
      public function prefixMessageWith(param1:String) : void
      {
         _SafeStr_2512 = param1 + "\n" + _SafeStr_2512;
      }
      
      public function get awaitConfirmationId() : int
      {
         return _SafeStr_8636;
      }
      
      public function isAwaitingConfirmation() : Boolean
      {
         return _SafeStr_8636 != 0;
      }
      
      public function isConfirmed(param1:String, param2:String) : void
      {
         _SafeStr_8636 = 0;
         _SafeStr_2512 = param1;
         _SafeStr_2652 = param2;
      }
      
      public function get messageId() : String
      {
         return _SafeStr_2652;
      }
      
      public function get senderId() : int
      {
         return _SafeStr_3130;
      }
      
      public function get senderName() : String
      {
         return _senderName;
      }
      
      public function get senderFigure() : String
      {
         return _SafeStr_3360;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2512 = "_-zR"
 * @identifier _SafeStr_2652 = "_-ym"
 * @identifier _SafeStr_3130 = "_-v6"
 * @identifier _SafeStr_3347 = "_-g1U"
 * @identifier _SafeStr_3360 = "_-W1o"
 * @identifier _SafeStr_3769 = "_-g1R"
 * @identifier _SafeStr_8636 = "_-9Q"
 * @identifier _SafeStr_10847 = "_-92f"
 * @identifier _SafeStr_10867 = "_-nu"
 */
