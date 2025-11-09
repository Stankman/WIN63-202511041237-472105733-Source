package com.sulake.habbo.room.utils
{
   import com.sulake.habbo.room.ISelectedRoomObjectData;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6033 implements ISelectedRoomObjectData
   {
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2537:int = 0;
      
      private var _SafeStr_9910:String = "";
      
      private var _SafeStr_2800:Vector3d = null;
      
      private var _SafeStr_2719:Vector3d = null;
      
      private var _SafeStr_3609:int = 0;
      
      private var _SafeStr_9484:String = null;
      
      private var _SafeStr_3054:IStuffData = null;
      
      private var _SafeStr_2288:int = -1;
      
      private var _animFrame:int = -1;
      
      private var _SafeStr_3734:String = null;
      
      public function _SafeCls_6033(param1:int, param2:int, param3:String, param4:IVector3d, param5:IVector3d, param6:int = 0, param7:String = null, param8:IStuffData = null, param9:int = -1, param10:int = -1, param11:String = null)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2537 = param2;
         _SafeStr_9910 = param3;
         _SafeStr_2800 = new Vector3d();
         _SafeStr_2800.assign(param4);
         _SafeStr_2719 = new Vector3d();
         _SafeStr_2719.assign(param5);
         _SafeStr_3609 = param6;
         _SafeStr_9484 = param7;
         _SafeStr_3054 = param8;
         _SafeStr_2288 = param9;
         _animFrame = param10;
         _SafeStr_3734 = param11;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get operation() : String
      {
         return _SafeStr_9910;
      }
      
      public function get loc() : Vector3d
      {
         return _SafeStr_2800;
      }
      
      public function get dir() : Vector3d
      {
         return _SafeStr_2719;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_3609;
      }
      
      public function get instanceData() : String
      {
         return _SafeStr_9484;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_3054;
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function get animFrame() : int
      {
         return _animFrame;
      }
      
      public function get posture() : String
      {
         return _SafeStr_3734;
      }
      
      public function dispose() : void
      {
         _SafeStr_2800 = null;
         _SafeStr_2719 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6033 = "_-xR"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2719 = "_-y1P"
 * @identifier _SafeStr_2800 = "_-n1N"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_3609 = "_-71G"
 * @identifier _SafeStr_3734 = "_-J1M"
 * @identifier _SafeStr_9484 = "_-02N"
 * @identifier _SafeStr_9910 = "_-G3"
 */
