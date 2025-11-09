package com.sulake.habbo.notifications.singular
{
   public class HabboNotificationItem
   {
      
      private var _style:HabboNotificationItemStyle;
      
      private var _content:String;
      
      private var _SafeStr_2452:SingularNotificationController;
      
      public function HabboNotificationItem(param1:String, param2:HabboNotificationItemStyle, param3:SingularNotificationController)
      {
         super();
         _content = param1;
         _style = param2;
         _SafeStr_2452 = param3;
      }
      
      public function get style() : HabboNotificationItemStyle
      {
         return _style;
      }
      
      public function get content() : String
      {
         return _content;
      }
      
      public function dispose() : void
      {
         _content = null;
         if(_style != null)
         {
            _style.dispose();
            _style = null;
         }
         _SafeStr_2452 = null;
      }
      
      public function ExecuteUiLinks() : void
      {
         if(_style.internalLink)
         {
            _SafeStr_2452.onInternalLink(_style.internalLink);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2452 = "_-D2J"
 */
