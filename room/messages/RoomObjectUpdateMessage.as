package com.sulake.room.messages
{
   import com.sulake.room.utils.IVector3d;
   
   public class RoomObjectUpdateMessage
   {
      
      protected var _SafeStr_2800:IVector3d;
      
      protected var _SafeStr_2719:IVector3d;
      
      public function RoomObjectUpdateMessage(param1:IVector3d, param2:IVector3d)
      {
         super();
         _SafeStr_2800 = param1;
         _SafeStr_2719 = param2;
      }
      
      public function get loc() : IVector3d
      {
         return _SafeStr_2800;
      }
      
      public function get dir() : IVector3d
      {
         return _SafeStr_2719;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2719 = "_-y1P"
 * @identifier _SafeStr_2800 = "_-n1N"
 */
