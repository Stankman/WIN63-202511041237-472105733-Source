package com.sulake.room.events
{
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectMouseEvent extends RoomObjectEvent
   {
      
      public static const ROOM_OBJECT_MOUSE_CLICK:String = "ROE_MOUSE_CLICK";
      
      public static const ROOM_OBJECT_MOUSE_ENTER:String = "ROE_MOUSE_ENTER";
      
      public static const ROOM_OBJECT_MOUSE_MOVE:String = "ROE_MOUSE_MOVE";
      
      public static const ROOM_OBJECT_MOUSE_LEAVE:String = "ROE_MOUSE_LEAVE";
      
      public static const ROOM_OBJECT_MOUSE_DOUBLE_CLICK:String = "ROE_MOUSE_DOUBLE_CLICK";
      
      public static const ROOM_OBJECT_MOUSE_DOWN:String = "ROE_MOUSE_DOWN";
      
      private var _SafeStr_9330:String = "";
      
      private var _altKey:Boolean;
      
      private var _ctrlKey:Boolean;
      
      private var _shiftKey:Boolean;
      
      private var _SafeStr_9923:Boolean;
      
      private var _SafeStr_3723:int;
      
      private var _SafeStr_3068:int;
      
      private var _SafeStr_9461:int;
      
      private var _SafeStr_9673:int;
      
      public function RoomObjectMouseEvent(param1:String, param2:IRoomObject, param3:String, param4:Boolean = false, param5:Boolean = false, param6:Boolean = false, param7:Boolean = false, param8:Boolean = false, param9:Boolean = false)
      {
         super(param1,param2,param8,param9);
         _SafeStr_9330 = param3;
         _altKey = param4;
         _ctrlKey = param5;
         _shiftKey = param6;
         _SafeStr_9923 = param7;
      }
      
      public function get eventId() : String
      {
         return _SafeStr_9330;
      }
      
      public function get altKey() : Boolean
      {
         return _altKey;
      }
      
      public function get ctrlKey() : Boolean
      {
         return _ctrlKey;
      }
      
      public function get shiftKey() : Boolean
      {
         return _shiftKey;
      }
      
      public function get buttonDown() : Boolean
      {
         return _SafeStr_9923;
      }
      
      public function get localX() : int
      {
         return _SafeStr_3723;
      }
      
      public function get localY() : int
      {
         return _SafeStr_3068;
      }
      
      public function get spriteOffsetX() : int
      {
         return _SafeStr_9461;
      }
      
      public function get spriteOffsetY() : int
      {
         return _SafeStr_9673;
      }
      
      public function set localX(param1:int) : void
      {
         _SafeStr_3723 = param1;
      }
      
      public function set localY(param1:int) : void
      {
         _SafeStr_3068 = param1;
      }
      
      public function set spriteOffsetX(param1:int) : void
      {
         _SafeStr_9461 = param1;
      }
      
      public function set spriteOffsetY(param1:int) : void
      {
         _SafeStr_9673 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3068 = "_-y1Y"
 * @identifier _SafeStr_3723 = "_-922"
 * @identifier _SafeStr_9330 = "_-N1B"
 * @identifier _SafeStr_9461 = "_-b1K"
 * @identifier _SafeStr_9673 = "_-526"
 * @identifier _SafeStr_9923 = "_-o16"
 */
