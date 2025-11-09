package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class RoomObjectRoomMaskUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const ADD_MASK:String = "RORMUM_ADD_MASK";
      
      public static const REMOVE_MASK:String = "RORMUM_ADD_MASK";
      
      public static const MASK_TYPE_DOOR:String = "door";
      
      public static const MASK_CATEGORY_WINDOW:String = "window";
      
      public static const MASK_CATEGORY_HOLE:String = "hole";
      
      private var _SafeStr_2391:String = "";
      
      private var _SafeStr_9987:String = "";
      
      private var _SafeStr_9665:String = "";
      
      private var _SafeStr_9813:Vector3d = null;
      
      private var _SafeStr_9716:String = "window";
      
      public function RoomObjectRoomMaskUpdateMessage(param1:String, param2:String, param3:String = null, param4:IVector3d = null, param5:String = "window")
      {
         super(null,null);
         _SafeStr_2391 = param1;
         _SafeStr_9987 = param2;
         _SafeStr_9665 = param3;
         if(param4 != null)
         {
            _SafeStr_9813 = new Vector3d(param4.x,param4.y,param4.z);
         }
         _SafeStr_9716 = param5;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get maskId() : String
      {
         return _SafeStr_9987;
      }
      
      public function get maskType() : String
      {
         return _SafeStr_9665;
      }
      
      public function get maskLocation() : IVector3d
      {
         return _SafeStr_9813;
      }
      
      public function get maskCategory() : String
      {
         return _SafeStr_9716;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_9665 = "_-8P"
 * @identifier _SafeStr_9716 = "_-vk"
 * @identifier _SafeStr_9813 = "_-H2c"
 * @identifier _SafeStr_9987 = "_-v1a"
 */
