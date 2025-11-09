package com.sulake.room.utils
{
   public class Vector3d implements IVector3d
   {
      
      private var _SafeStr_2146:Number;
      
      private var _SafeStr_2143:Number;
      
      private var _SafeStr_2142:Number;
      
      private var _length:Number = NaN;
      
      public function Vector3d(param1:Number = 0, param2:Number = 0, param3:Number = 0)
      {
         super();
         _SafeStr_2146 = param1;
         _SafeStr_2143 = param2;
         _SafeStr_2142 = param3;
      }
      
      public static function sum(param1:IVector3d, param2:IVector3d) : Vector3d
      {
         if(param1 == null || param2 == null)
         {
            return null;
         }
         return new Vector3d(param1.x + param2.x,param1.y + param2.y,param1.z + param2.z);
      }
      
      public static function dif(param1:IVector3d, param2:IVector3d) : Vector3d
      {
         if(param1 == null || param2 == null)
         {
            return null;
         }
         return new Vector3d(param1.x - param2.x,param1.y - param2.y,param1.z - param2.z);
      }
      
      public static function product(param1:IVector3d, param2:Number) : Vector3d
      {
         if(param1 == null)
         {
            return null;
         }
         return new Vector3d(param1.x * param2,param1.y * param2,param1.z * param2);
      }
      
      public static function dotProduct(param1:IVector3d, param2:IVector3d) : Number
      {
         if(param1 == null || param2 == null)
         {
            return 0;
         }
         return param1.x * param2.x + param1.y * param2.y + param1.z * param2.z;
      }
      
      public static function crossProduct(param1:IVector3d, param2:IVector3d) : Vector3d
      {
         if(param1 == null || param2 == null)
         {
            return null;
         }
         return new Vector3d(param1.y * param2.z - param1.z * param2.y,param1.z * param2.x - param1.x * param2.z,param1.x * param2.y - param1.y * param2.x);
      }
      
      public static function scalarProjection(param1:IVector3d, param2:IVector3d) : Number
      {
         if(param1 == null || param2 == null)
         {
            return -1;
         }
         var _loc3_:Number = param2.length;
         if(_loc3_ > 0)
         {
            return (param1.x * param2.x + param1.y * param2.y + param1.z * param2.z) / _loc3_;
         }
         return -1;
      }
      
      public static function cosAngle(param1:IVector3d, param2:IVector3d) : Number
      {
         if(param1 == null || param2 == null)
         {
            return 0;
         }
         var _loc3_:Number = param1.length * param2.length;
         if(_loc3_ == 0)
         {
            return 0;
         }
         return Vector3d.dotProduct(param1,param2) / _loc3_;
      }
      
      public static function isEqual(param1:IVector3d, param2:IVector3d) : Boolean
      {
         if(param1 == null || param2 == null)
         {
            return false;
         }
         if(param1.x == param2.x && param1.y == param2.y && param1.z == param2.z)
         {
            return true;
         }
         return false;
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
      
      public function get length() : Number
      {
         if(isNaN(_length))
         {
            _length = Math.sqrt(_SafeStr_2146 * _SafeStr_2146 + _SafeStr_2143 * _SafeStr_2143 + _SafeStr_2142 * _SafeStr_2142);
         }
         return _length;
      }
      
      public function set x(param1:Number) : void
      {
         _SafeStr_2146 = param1;
         _length = NaN;
      }
      
      public function set y(param1:Number) : void
      {
         _SafeStr_2143 = param1;
         _length = NaN;
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_2142 = param1;
         _length = NaN;
      }
      
      public function negate() : void
      {
         _SafeStr_2146 = -_SafeStr_2146;
         _SafeStr_2143 = -_SafeStr_2143;
         _SafeStr_2142 = -_SafeStr_2142;
      }
      
      public function add(param1:IVector3d) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_2146 += param1.x;
         _SafeStr_2143 += param1.y;
         _SafeStr_2142 += param1.z;
         _length = NaN;
      }
      
      public function sub(param1:IVector3d) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_2146 -= param1.x;
         _SafeStr_2143 -= param1.y;
         _SafeStr_2142 -= param1.z;
         _length = NaN;
      }
      
      public function mul(param1:Number) : void
      {
         _SafeStr_2146 *= param1;
         _SafeStr_2143 *= param1;
         _SafeStr_2142 *= param1;
         _length = NaN;
      }
      
      public function div(param1:Number) : void
      {
         if(param1 != 0)
         {
            _SafeStr_2146 /= param1;
            _SafeStr_2143 /= param1;
            _SafeStr_2142 /= param1;
            _length = NaN;
         }
      }
      
      public function assign(param1:IVector3d) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_2146 = param1.x;
         _SafeStr_2143 = param1.y;
         _SafeStr_2142 = param1.z;
         _length = NaN;
      }
      
      public function toString() : String
      {
         return "(" + [_SafeStr_2146,_SafeStr_2143,_SafeStr_2142].join(",") + ")";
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
