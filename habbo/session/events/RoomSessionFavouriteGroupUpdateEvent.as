package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionFavouriteGroupUpdateEvent extends RoomSessionEvent
   {
      
      public static const _SafeStr_10896:String = "rsfgue_favourite_group_update";
      
      private var _SafeStr_2934:int;
      
      private var _SafeStr_3393:int;
      
      private var _habboGroupName:String;
      
      private var _status:int;
      
      public function RoomSessionFavouriteGroupUpdateEvent(param1:IRoomSession, param2:int, param3:int, param4:int, param5:String, param6:Boolean = false, param7:Boolean = false)
      {
         super("rsfgue_favourite_group_update",param1,param6,param7);
         _SafeStr_2934 = param2;
         _SafeStr_3393 = param3;
         _habboGroupName = param5;
         _status = param4;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_2934;
      }
      
      public function get habboGroupId() : int
      {
         return _SafeStr_3393;
      }
      
      public function get habboGroupName() : String
      {
         return _habboGroupName;
      }
      
      public function get status() : int
      {
         return _status;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2934 = "_-U16"
 * @identifier _SafeStr_3393 = "_-K1F"
 * @identifier _SafeStr_10896 = "_-VW"
 */
