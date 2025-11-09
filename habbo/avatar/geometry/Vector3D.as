package com.sulake.habbo.avatar.geometry
{
   public class Vector3D
   {
      
      private var _SafeStr_2146:Number;
      
      private var _SafeStr_2143:Number;
      
      private var _SafeStr_2142:Number;
      
      public function Vector3D(param1:Number = 0, param2:Number = 0, param3:Number = 0)
      {
         super();
         _SafeStr_2146 = param1;
         _SafeStr_2143 = param2;
         _SafeStr_2142 = param3;
      }
      
      public static function dot(param1:Vector3D, param2:Vector3D) : Number
      {
         return param1.x * param2.x + param1.y * param2.y + param1.z * param2.z;
      }
      
      public static function cross(param1:Vector3D, param2:Vector3D) : Vector3D
      {
         var _loc3_:Vector3D = new Vector3D();
         _loc3_.x = param1.y * param2.z - param1.z * param2.y;
         _loc3_.y = param1.z * param2.x - param1.x * param2.z;
         _loc3_.z = param1.x * param2.y - param1.y * param2.x;
         return _loc3_;
      }
      
      public static function subtract(param1:Vector3D, param2:Vector3D) : Vector3D
      {
         return new Vector3D(param1.x - param2.x,param1.y - param2.y,param1.z - param2.z);
      }
      
      public function dot(param1:Vector3D) : Number
      {
         return _SafeStr_2146 * param1.x + _SafeStr_2143 * param1.y + _SafeStr_2142 * param1.z;
      }
      
      public function cross(param1:Vector3D) : Vector3D
      {
         var _loc2_:Vector3D = new Vector3D();
         _loc2_.x = _SafeStr_2143 * param1.z - _SafeStr_2142 * param1.y;
         _loc2_.y = _SafeStr_2142 * param1.x - _SafeStr_2146 * param1.z;
         _loc2_.z = _SafeStr_2146 * param1.y - _SafeStr_2143 * param1.x;
         return _loc2_;
      }
      
      public function subtract(param1:Vector3D) : void
      {
         _SafeStr_2146 -= param1.x;
         _SafeStr_2143 -= param1.y;
         _SafeStr_2142 -= param1.z;
      }
      
      public function add(param1:Vector3D) : void
      {
         _SafeStr_2146 += param1.x;
         _SafeStr_2143 += param1.y;
         _SafeStr_2142 += param1.z;
      }
      
      public function normalize() : void
      {
         var _loc1_:Number = 1 / this.length();
         _SafeStr_2146 *= _loc1_;
         _SafeStr_2143 *= _loc1_;
         _SafeStr_2142 *= _loc1_;
      }
      
      public function length() : Number
      {
         return Math.sqrt(_SafeStr_2146 * _SafeStr_2146 + _SafeStr_2143 * _SafeStr_2143 + _SafeStr_2142 * _SafeStr_2142);
      }
      
      public function toString() : String
      {
         return "Vector3D: (" + _SafeStr_2146 + "," + _SafeStr_2143 + "," + _SafeStr_2142 + ")";
      }
      
      public function get x() : Number
      {
         return _SafeStr_2146;
      }
      
      public function get y() : Number
      {
         return _SafeStr_2143;
      }
      
      public function get z() : Number
      {
         return _SafeStr_2142;
      }
      
      public function set x(param1:Number) : void
      {
         _SafeStr_2146 = param1;
      }
      
      public function set y(param1:Number) : void
      {
         _SafeStr_2143 = param1;
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_2142 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2142 = "_-6F"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 */
