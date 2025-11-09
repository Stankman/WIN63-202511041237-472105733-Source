package com.sulake.room.events
{
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class RoomObjectEvent extends Event
   {
      
      private var _SafeStr_6981:IRoomObject;
      
      public function RoomObjectEvent(param1:String, param2:IRoomObject, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_6981 = param2;
      }
      
      public function get object() : IRoomObject
      {
         return _SafeStr_6981;
      }
      
      public function get objectId() : int
      {
         if(_SafeStr_6981 != null)
         {
            return _SafeStr_6981.getId();
         }
         return -1;
      }
      
      public function get objectType() : String
      {
         if(_SafeStr_6981 != null)
         {
            return _SafeStr_6981.getType();
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6981 = "_-92S"
 */
