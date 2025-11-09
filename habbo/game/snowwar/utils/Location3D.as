package com.sulake.habbo.game.snowwar.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public class Location3D implements _SafeCls_47
   {
      
      private var _SafeStr_2146:int;
      
      private var _SafeStr_2143:int;
      
      private var _SafeStr_2142:int;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function Location3D(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_2146 = param1;
         _SafeStr_2143 = param2;
         _SafeStr_2142 = param3;
      }
      
      public static function isInDistanceStatic(param1:int, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         var _loc7_:int = param3 - param1;
         if(_loc7_ < 0)
         {
            _loc7_ = -_loc7_;
         }
         var _loc6_:int = param4 - param2;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         if(_loc6_ > param5 || _loc7_ > param5)
         {
            return false;
         }
         if(_loc7_ * _loc7_ + _loc6_ * _loc6_ < param5 * param5)
         {
            return true;
         }
         return false;
      }
      
      public function dispose() : void
      {
         _SafeStr_2146 = 0;
         _SafeStr_2143 = 0;
         _SafeStr_2142 = 0;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
      
      public function get z() : int
      {
         return _SafeStr_2142;
      }
      
      public function changeLocation(param1:int, param2:int, param3:int) : void
      {
         _SafeStr_2146 = param1;
         _SafeStr_2143 = param2;
         _SafeStr_2142 = param3;
      }
      
      public function change2DLocation(param1:int, param2:int) : void
      {
         _SafeStr_2146 = param1;
         _SafeStr_2143 = param2;
      }
      
      public function changeLocationToLocation(param1:Location3D) : void
      {
         _SafeStr_2146 = param1._SafeStr_2146;
         _SafeStr_2143 = param1._SafeStr_2143;
         _SafeStr_2142 = param1._SafeStr_2142;
      }
      
      public function distanceTo(param1:Location3D) : int
      {
         var _loc2_:int = param1._SafeStr_2146 - _SafeStr_2146;
         var _loc3_:int = param1._SafeStr_2143 - _SafeStr_2143;
         var _loc4_:int = param1._SafeStr_2142 - _SafeStr_2142;
         return int(Math.abs(_loc2_) + Math.abs(_loc3_) + Math.abs(_loc4_));
      }
      
      public function directionTo(param1:Location3D) : Direction8
      {
         if(param1._SafeStr_2146 == _SafeStr_2146 && param1._SafeStr_2143 == _SafeStr_2143)
         {
            return null;
         }
         var _loc3_:int = param1._SafeStr_2146 - _SafeStr_2146;
         var _loc2_:int = param1._SafeStr_2143 - _SafeStr_2143;
         var _loc4_:int = Direction360.getAngleFromComponents(_loc3_,_loc2_);
         return Direction360.direction360ValueToDirection8(_loc4_);
      }
      
      public function equals(param1:Object) : Boolean
      {
         if(this == param1)
         {
            return true;
         }
         if(!(param1 is Location3D))
         {
            return false;
         }
         var _loc2_:Location3D = Location3D(param1);
         if(_SafeStr_2146 != _loc2_._SafeStr_2146)
         {
            return false;
         }
         if(_SafeStr_2143 != _loc2_._SafeStr_2143)
         {
            return false;
         }
         if(_SafeStr_2142 != _loc2_._SafeStr_2142)
         {
            return false;
         }
         return true;
      }
      
      public function hashCode() : int
      {
         var _loc1_:int = 0;
         _loc1_ = _SafeStr_2146;
         _loc1_ = 29 * _loc1_ + _SafeStr_2143;
         return 29 * _loc1_ + _SafeStr_2142;
      }
      
      public function toString() : String
      {
         return "_x:" + _SafeStr_2146 + "yy:" + _SafeStr_2143 + "_zz:" + _SafeStr_2142;
      }
      
      public function isInDistance(param1:Location3D, param2:int) : Boolean
      {
         return isInDistanceStatic(_SafeStr_2146,_SafeStr_2143,param1._SafeStr_2146,param1._SafeStr_2143,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_2142 = "_-6F"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2472 = "_-71o"
 */
