package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomObjectMouseEvent;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class RoomObjectWallMouseEvent extends RoomObjectMouseEvent
   {
      
      private var _SafeStr_2146:Number;
      
      private var _SafeStr_2143:Number;
      
      private var _SafeStr_3136:Number;
      
      private var _SafeStr_9184:Vector3d = null;
      
      private var _SafeStr_9234:Vector3d = null;
      
      private var _SafeStr_9202:Vector3d = null;
      
      public function RoomObjectWallMouseEvent(param1:String, param2:IRoomObject, param3:String, param4:IVector3d, param5:IVector3d, param6:IVector3d, param7:Number, param8:Number, param9:Number, param10:Boolean = false, param11:Boolean = false, param12:Boolean = false, param13:Boolean = false, param14:Boolean = false, param15:Boolean = false)
      {
         super(param1,param2,param3,param10,param11,param12,param13,param14,param15);
         _SafeStr_9184 = new Vector3d();
         _SafeStr_9184.assign(param4);
         _SafeStr_9234 = new Vector3d();
         _SafeStr_9234.assign(param5);
         _SafeStr_9202 = new Vector3d();
         _SafeStr_9202.assign(param6);
         _SafeStr_2146 = param7;
         _SafeStr_2143 = param8;
         _SafeStr_3136 = param9;
      }
      
      public function get wallLocation() : IVector3d
      {
         return _SafeStr_9184;
      }
      
      public function get wallWidth() : IVector3d
      {
         return _SafeStr_9234;
      }
      
      public function get wallHeight() : IVector3d
      {
         return _SafeStr_9202;
      }
      
      public function get x() : Number
      {
         return _SafeStr_2146;
      }
      
      public function get y() : Number
      {
         return _SafeStr_2143;
      }
      
      public function get direction() : Number
      {
         return _SafeStr_3136;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_9184 = "_-82i"
 * @identifier _SafeStr_9202 = "_-jP"
 * @identifier _SafeStr_9234 = "_-Eq"
 */
