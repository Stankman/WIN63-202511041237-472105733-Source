package com.sulake.habbo.freeflowchat.data
{
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   import com.sulake.room.utils.IVector3d;
   
   public class ChatItem
   {
      
      private var _SafeStr_2787:int = 0;
      
      private var _SafeStr_2533:int = 0;
      
      private var _SafeStr_2585:int = 0;
      
      private var _text:String = "";
      
      private var _SafeStr_7133:int = 0;
      
      private var _SafeStr_2404:Array;
      
      private var _style:int;
      
      private var _SafeStr_9586:IVector3d;
      
      private var _forcedColor:*;
      
      private var _SafeStr_9624:*;
      
      private var _SafeStr_9737:String;
      
      private var _forcedUserName:String;
      
      private var _SafeStr_2730:int;
      
      public function ChatItem(param1:RoomSessionChatEvent, param2:int, param3:IVector3d = null, param4:int = 0, param5:* = null, param6:* = null, param7:String = null, param8:String = null)
      {
         super();
         _SafeStr_2787 = param2;
         _SafeStr_9586 = param3;
         _SafeStr_2533 = param1.userId;
         if(param1.session)
         {
            _SafeStr_2585 = param1.session.roomId;
         }
         else
         {
            _SafeStr_2585 = 1;
         }
         _text = param1.text;
         _SafeStr_7133 = param1.chatType;
         _style = param1.style;
         _SafeStr_2404 = new Array(param1.links);
         _forcedColor = param6;
         _SafeStr_9624 = param5;
         _SafeStr_9737 = param7;
         _forcedUserName = param8;
         _SafeStr_2730 = param4;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get chatType() : int
      {
         return _SafeStr_7133;
      }
      
      public function get links() : Array
      {
         return _SafeStr_2404;
      }
      
      public function get style() : int
      {
         return _style;
      }
      
      public function get timeStamp() : uint
      {
         return _SafeStr_2787;
      }
      
      public function get userLocation() : IVector3d
      {
         return _SafeStr_9586;
      }
      
      public function get forcedColor() : *
      {
         return _forcedColor;
      }
      
      public function get forcedScreenLocation() : *
      {
         return _SafeStr_9624;
      }
      
      public function get forcedFigure() : String
      {
         return _SafeStr_9737;
      }
      
      public function get forcedUserName() : String
      {
         return _forcedUserName;
      }
      
      public function get extraParam() : int
      {
         return _SafeStr_2730;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2404 = "_-B21"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2730 = "_-A2G"
 * @identifier _SafeStr_2787 = "_-X1u"
 * @identifier _SafeStr_7133 = "_-M2t"
 * @identifier _SafeStr_9586 = "_-82m"
 * @identifier _SafeStr_9624 = "_-J2b"
 * @identifier _SafeStr_9737 = "_-Nd"
 */
