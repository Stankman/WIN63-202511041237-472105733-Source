package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.utils.Vector3d;
   
   public class RoomObjectTileCursorUpdateMessage extends RoomObjectUpdateMessage
   {
      
      private var _SafeStr_2160:Number;
      
      private var _SafeStr_9756:String;
      
      private var _SafeStr_3008:Boolean;
      
      private var _SafeStr_9652:Boolean;
      
      public function RoomObjectTileCursorUpdateMessage(param1:Vector3d, param2:Number, param3:Boolean, param4:String, param5:Boolean = false)
      {
         super(param1,null);
         _SafeStr_2160 = param2;
         _SafeStr_3008 = param3;
         _SafeStr_9756 = param4;
         _SafeStr_9652 = param5;
      }
      
      public function get height() : Number
      {
         return _SafeStr_2160;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_3008;
      }
      
      public function get sourceEventId() : String
      {
         return _SafeStr_9756;
      }
      
      public function get toggleVisibility() : Boolean
      {
         return _SafeStr_9652;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_3008 = "_-Te"
 * @identifier _SafeStr_9652 = "_-Bz"
 * @identifier _SafeStr_9756 = "_-416"
 */
