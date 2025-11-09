package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_6274;
   import com.sulake.habbo.friendbar.data._SafeCls_6148;
   
   public class QuestToken extends Token
   {
      
      public function QuestToken(param1:_SafeCls_6274, param2:_SafeCls_6148)
      {
         super(param2);
         var _loc3_:String = "${quests." + param2.message + ".name}";
         prepare("${friendbar.notify.quest}",_loc3_,"message_piece_xml","friend_bar_event_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6148 = "_-w1I"
 * @identifier _SafeCls_6274 = "_-ez"
 */
