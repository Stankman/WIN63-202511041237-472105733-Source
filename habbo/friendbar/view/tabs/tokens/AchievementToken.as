package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_6274;
   import com.sulake.habbo.friendbar.data._SafeCls_6148;
   import com.sulake.habbo.localization._SafeCls_52;
   
   public class AchievementToken extends Token
   {
      
      public function AchievementToken(param1:_SafeCls_6274, param2:_SafeCls_6148, param3:_SafeCls_52)
      {
         super(param2);
         var _loc4_:String = param3.getBadgeName(param2.message);
         prepare("${friendbar.notify.achievement}",_loc4_,"message_piece_xml","friend_bar_event_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_6148 = "_-w1I"
 * @identifier _SafeCls_6274 = "_-ez"
 */
