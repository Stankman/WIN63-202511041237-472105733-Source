package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_6274;
   import com.sulake.habbo.friendbar.data._SafeCls_6148;
   
   public class RoomEventToken extends Token
   {
      
      public function RoomEventToken(param1:_SafeCls_6274, param2:_SafeCls_6148)
      {
         super(param2);
         prepare("${friendbar.notify.event}",param2.message,"message_piece_xml","friend_bar_event_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6148 = "_-w1I"
 * @identifier _SafeCls_6274 = "_-ez"
 */
