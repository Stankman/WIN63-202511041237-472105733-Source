package com.sulake.habbo.room.utils
{
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6122
   {
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_3609:int = 0;
      
      private var _SafeStr_2391:String = null;
      
      private var _SafeStr_2800:Vector3d = new Vector3d();
      
      private var _SafeStr_2719:Vector3d = new Vector3d();
      
      private var _SafeStr_2288:int = 0;
      
      private var _SafeStr_2158:IStuffData = null;
      
      private var _SafeStr_2830:Number = NaN;
      
      private var _expiryTime:int = -1;
      
      private var _SafeStr_3214:int = 0;
      
      private var _SafeStr_3064:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_9590:Boolean = true;
      
      private var _realRoomObject:Boolean = true;
      
      private var _SafeStr_3196:Number;
      
      public function _SafeCls_6122(param1:int, param2:int, param3:String, param4:IVector3d, param5:IVector3d, param6:int, param7:IStuffData, param8:Number = NaN, param9:int = -1, param10:int = 0, param11:int = 0, param12:String = "", param13:Boolean = true, param14:Boolean = true, param15:Number = -1)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_3609 = param2;
         _SafeStr_2391 = param3;
         _SafeStr_2800.assign(param4);
         _SafeStr_2719.assign(param5);
         _SafeStr_2288 = param6;
         _SafeStr_2158 = param7;
         _SafeStr_2830 = param8;
         _expiryTime = param9;
         _SafeStr_3214 = param10;
         _SafeStr_3064 = param11;
         _ownerName = param12;
         _SafeStr_9590 = param13;
         _realRoomObject = param14;
         _SafeStr_3196 = param15;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_3609;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get loc() : IVector3d
      {
         return _SafeStr_2800;
      }
      
      public function get dir() : IVector3d
      {
         return _SafeStr_2719;
      }
      
      public function get state() : int
      {
         return _SafeStr_2288;
      }
      
      public function get data() : IStuffData
      {
         return _SafeStr_2158;
      }
      
      public function get extra() : Number
      {
         return _SafeStr_2830;
      }
      
      public function get expiryTime() : int
      {
         return _expiryTime;
      }
      
      public function get usagePolicy() : int
      {
         return _SafeStr_3214;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_3064;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get synchronized() : Boolean
      {
         return _SafeStr_9590;
      }
      
      public function get realRoomObject() : Boolean
      {
         return _realRoomObject;
      }
      
      public function get sizeZ() : Number
      {
         return _SafeStr_3196;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6122 = "_-J1U"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2719 = "_-y1P"
 * @identifier _SafeStr_2800 = "_-n1N"
 * @identifier _SafeStr_2830 = "_-84"
 * @identifier _SafeStr_3064 = "_-NL"
 * @identifier _SafeStr_3196 = "_-Yw"
 * @identifier _SafeStr_3214 = "_-518"
 * @identifier _SafeStr_3609 = "_-71G"
 * @identifier _SafeStr_9590 = "_-U1l"
 */
