package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import flash.display.BitmapData;
   
   public class RoomObjectRoomAdUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const ROOM_AD_ACTIVATE:String = "RORUM_ROOM_AD_ACTIVATE";
      
      public static const ROOM_BILLBOARD_IMAGE_LOADED:String = "RORUM_ROOM_BILLBOARD_IMAGE_LOADED";
      
      public static const ROOM_BILLBOARD_LOADING_FAILED:String = "RORUM_ROOM_BILLBOARD_IMAGE_LOADING_FAILED";
      
      private var _SafeStr_2391:String;
      
      private var _asset:String;
      
      private var _SafeStr_8779:String;
      
      private var _SafeStr_2599:int;
      
      private var _bitmapData:BitmapData;
      
      public function RoomObjectRoomAdUpdateMessage(param1:String, param2:String, param3:String, param4:int = -1, param5:BitmapData = null)
      {
         super(null,null);
         _SafeStr_2391 = param1;
         _asset = param2;
         _SafeStr_8779 = param3;
         _SafeStr_2599 = param4;
         _bitmapData = param5;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get asset() : String
      {
         return _asset;
      }
      
      public function get clickUrl() : String
      {
         return _SafeStr_8779;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get bitmapData() : BitmapData
      {
         return _bitmapData;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_8779 = "_-uu"
 */
