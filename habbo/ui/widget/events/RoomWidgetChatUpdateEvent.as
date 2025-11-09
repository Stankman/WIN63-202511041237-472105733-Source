package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetChatUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const WIDGET_UPDATE_EVENT_CHAT:String = "RWCUE_EVENT_CHAT";
      
      public static const CHAT_TYPE_SPEAK:int = 0;
      
      public static const CHAT_TYPE_WHISPER:int = 1;
      
      public static const CHAT_TYPE_SHOUT:int = 2;
      
      public static const CHAT_TYPE_RESPECT:int = 3;
      
      public static const CHAT_TYPE_PETRESPECT:int = 4;
      
      public static const CHAT_TYPE_NOTIFY:int = 5;
      
      public static const CHAT_TYPE_PETTREAT:int = 6;
      
      public static const CHAT_TYPE_PETREVIVE:int = 7;
      
      public static const CHAT_TYPE_PET_REBREED_FERTILIZE:int = 8;
      
      public static const CHAT_TYPE_PET_SPEED_FERTILIZE:int = 9;
      
      public static const CHAT_TYPE_BOT_SPEAK:int = 10;
      
      public static const CHAT_TYPE_BOT_SHOUT:int = 11;
      
      public static const CHAT_TYPE_BOT_WHISPER:int = 12;
      
      private var _SafeStr_2533:int = 0;
      
      private var _text:String = "";
      
      private var _SafeStr_7133:int = 0;
      
      private var _userName:String;
      
      private var _SafeStr_2404:Array;
      
      private var _SafeStr_10065:Number;
      
      private var _SafeStr_9762:Number;
      
      private var _SafeStr_9583:BitmapData;
      
      private var _userColor:uint;
      
      private var _SafeStr_2585:int;
      
      private var _SafeStr_3657:int;
      
      private var _SafeStr_3373:int;
      
      private var _SafeStr_9569:int;
      
      private var _SafeStr_2568:int;
      
      public function RoomWidgetChatUpdateEvent(param1:String, param2:int, param3:String, param4:String, param5:int, param6:int, param7:int, param8:Number, param9:Number, param10:BitmapData, param11:uint, param12:int, param13:int = 0, param14:int = 0, param15:Array = null, param16:Boolean = false, param17:Boolean = false)
      {
         super(param1,param16,param17);
         _SafeStr_2533 = param2;
         _text = param3;
         _SafeStr_7133 = param13;
         _userName = param4;
         _SafeStr_3657 = param5;
         _SafeStr_3373 = param6;
         _SafeStr_9569 = param7;
         _SafeStr_2404 = param15;
         _SafeStr_10065 = param8;
         _SafeStr_9762 = param9;
         _SafeStr_9583 = param10;
         _userColor = param11;
         _SafeStr_2585 = param12;
         _SafeStr_2568 = param14;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get chatType() : int
      {
         return _SafeStr_7133;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get userCategory() : int
      {
         return _SafeStr_3657;
      }
      
      public function get userType() : int
      {
         return _SafeStr_3373;
      }
      
      public function get petType() : int
      {
         return _SafeStr_9569;
      }
      
      public function get links() : Array
      {
         return _SafeStr_2404;
      }
      
      public function get userX() : Number
      {
         return _SafeStr_10065;
      }
      
      public function get userY() : Number
      {
         return _SafeStr_9762;
      }
      
      public function get userImage() : BitmapData
      {
         return _SafeStr_9583;
      }
      
      public function get userColor() : uint
      {
         return _userColor;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get styleId() : int
      {
         return _SafeStr_2568;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2404 = "_-B21"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2568 = "_-926"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_3373 = "_-D1G"
 * @identifier _SafeStr_3657 = "_-Y1I"
 * @identifier _SafeStr_7133 = "_-M2t"
 * @identifier _SafeStr_9569 = "_-A1Y"
 * @identifier _SafeStr_9583 = "_-qa"
 * @identifier _SafeStr_9762 = "_-F1S"
 * @identifier _SafeStr_10065 = "_-s1f"
 */
