package com.sulake.habbo.tracking
{
   public class HabboLoginTrackingStep
   {
      
      public static const CONNECTION_INIT:String = "client.init.socket.init";
      
      public static const CONNECTION_ESTABLISHED:String = "client.init.socket.ok";
      
      public static const HANDSHAKING:String = "client.init.handshake.start";
      
      public static const _SafeStr_4056:String = "client.init.handshake.ok";
      
      public static const _SafeStr_4193:String = "client.init.handshake.fail";
      
      public static const AUTHENTICATED:String = "client.init.auth.ok";
      
      public static const ROOM_ENTER:String = "client.init.room.enter";
      
      public static const HOTELVIEW_LOAD_START:String = "client.init.hotelview.start";
      
      public static const HOTELVIEW_LOAD_OK:String = "client.init.hotelview.ok";
      
      public static const HOTELVIEW_LOAD_FAILED:String = "client.init.hotelview.fail";
      
      public function HabboLoginTrackingStep()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4056 = "_-x1g"
 * @identifier _SafeStr_4193 = "_-G13"
 */
