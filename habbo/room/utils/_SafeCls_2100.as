package com.sulake.habbo.room.utils
{
   import com.sulake.room.utils.IVector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2100
   {
      
      private var _SafeStr_2585:int;
      
      private var _SafeStr_2158:XML;
      
      private var _SafeStr_2755:String = null;
      
      private var _SafeStr_2510:String = null;
      
      private var _SafeStr_2507:String = null;
      
      private var _SafeStr_9859:IVector3d;
      
      public function _SafeCls_2100(param1:int, param2:XML)
      {
         super();
         _SafeStr_2585 = param1;
         _SafeStr_2158 = param2;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get data() : XML
      {
         return _SafeStr_2158;
      }
      
      public function get floorType() : String
      {
         return _SafeStr_2755;
      }
      
      public function set floorType(param1:String) : void
      {
         _SafeStr_2755 = param1;
      }
      
      public function get wallType() : String
      {
         return _SafeStr_2510;
      }
      
      public function set wallType(param1:String) : void
      {
         _SafeStr_2510 = param1;
      }
      
      public function get landscapeType() : String
      {
         return _SafeStr_2507;
      }
      
      public function set landscapeType(param1:String) : void
      {
         _SafeStr_2507 = param1;
      }
      
      public function get cameraInitPosition() : IVector3d
      {
         return _SafeStr_9859;
      }
      
      public function set cameraInitPosition(param1:IVector3d) : void
      {
         _SafeStr_9859 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2100 = "_-F2z"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2507 = "_-vf"
 * @identifier _SafeStr_2510 = "_-G1J"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2755 = "_-Z1f"
 * @identifier _SafeStr_9859 = "_-bC"
 */
