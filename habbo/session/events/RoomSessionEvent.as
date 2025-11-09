package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   import flash.events.Event;
   
   public class RoomSessionEvent extends Event
   {
      
      public static const _SafeStr_10288:String = "RSE_CREATED";
      
      public static const _SafeStr_10930:String = "RSE_STARTED";
      
      public static const _SafeStr_10844:String = "RSE_ENDED";
      
      public static const SESSION_ROOM_DATA:String = "RSE_ROOM_DATA";
      
      private var _SafeStr_2166:IRoomSession;
      
      private var _SafeStr_10059:Boolean;
      
      public function RoomSessionEvent(param1:String, param2:IRoomSession, param3:Boolean = true, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _SafeStr_2166 = param2;
         _SafeStr_10059 = param3;
      }
      
      public function get session() : IRoomSession
      {
         return _SafeStr_2166;
      }
      
      public function get openLandingPage() : Boolean
      {
         return _SafeStr_10059;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2166 = "_-Sd"
 * @identifier _SafeStr_10059 = "_-h1H"
 * @identifier _SafeStr_10288 = "_-41R"
 * @identifier _SafeStr_10844 = "_-Y1q"
 * @identifier _SafeStr_10930 = "_-52x"
 */
