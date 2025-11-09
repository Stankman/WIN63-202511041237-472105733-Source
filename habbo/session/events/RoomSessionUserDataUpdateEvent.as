package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session._SafeCls_6113;
   
   public class RoomSessionUserDataUpdateEvent extends RoomSessionEvent
   {
      
      public static const USER_DATA_UPDATED:String = "rsudue_user_data_updated";
      
      private var _addedUsers:Vector.<_SafeCls_6113>;
      
      public function RoomSessionUserDataUpdateEvent(param1:IRoomSession, param2:Vector.<_SafeCls_6113>, param3:Boolean = false, param4:Boolean = false)
      {
         super("rsudue_user_data_updated",param1,param3,param4);
         _addedUsers = param2;
      }
      
      public function get addedUsers() : Vector.<_SafeCls_6113>
      {
         return _addedUsers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6113 = "_-62m"
 */
