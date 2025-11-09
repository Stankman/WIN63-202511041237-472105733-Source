package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetAvatarInfoEvent extends RoomWidgetUpdateEvent
   {
      
      public static const AVATAR_INFO:String = "RWAIE_AVATAR_INFO";
      
      private var _SafeStr_2533:int;
      
      private var _userName:String;
      
      private var _SafeStr_3373:int;
      
      private var _SafeStr_9077:Boolean;
      
      private var _SafeStr_2934:int;
      
      public function RoomWidgetAvatarInfoEvent(param1:int, param2:String, param3:int, param4:int, param5:Boolean, param6:Boolean = false, param7:Boolean = false)
      {
         super("RWAIE_AVATAR_INFO",param6,param7);
         _SafeStr_2533 = param1;
         _userName = param2;
         _SafeStr_3373 = param3;
         _SafeStr_2934 = param4;
         _SafeStr_9077 = param5;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get userType() : int
      {
         return _SafeStr_3373;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_2934;
      }
      
      public function get allowNameChange() : Boolean
      {
         return _SafeStr_9077;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2934 = "_-U16"
 * @identifier _SafeStr_3373 = "_-D1G"
 * @identifier _SafeStr_9077 = "_-dV"
 */
