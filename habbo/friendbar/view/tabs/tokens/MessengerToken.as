package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_6274;
   import com.sulake.habbo.friendbar.data._SafeCls_6148;
   
   public class MessengerToken extends Token
   {
      
      public function MessengerToken(param1:_SafeCls_6274, param2:_SafeCls_6148)
      {
         super(param2);
         prepare("${friendbar.notify.messenger}",param2.message,"message_piece_xml","messenger_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6148 = "_-w1I"
 * @identifier _SafeCls_6274 = "_-ez"
 */
