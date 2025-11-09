package com.sulake.habbo.room.utils
{
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5971
   {
      
      private static const MOVE_SPEED_DENOMINATOR:Number = 12;
      
      private var _SafeStr_3207:int = -1;
      
      private var _SafeStr_10014:int = -2;
      
      private var _SafeStr_6749:Vector3d = null;
      
      private var _SafeStr_8198:Number = 0;
      
      private var _SafeStr_8511:Number = 0;
      
      private var _SafeStr_8894:Boolean = false;
      
      private var _SafeStr_6704:Vector3d = null;
      
      private var _SafeStr_9405:Vector3d = new Vector3d();
      
      private var _SafeStr_10052:Boolean = false;
      
      private var _SafeStr_9712:Boolean = false;
      
      private var _SafeStr_9879:Boolean = false;
      
      private var _SafeStr_9744:Boolean = false;
      
      private var _SafeStr_9508:int = 0;
      
      private var _SafeStr_9431:int = 0;
      
      private var _SafeStr_3537:int = 0;
      
      private var _SafeStr_10073:int = 0;
      
      private var _SafeStr_10083:int = 0;
      
      private var _SafeStr_8749:int = -1;
      
      private var _SafeStr_8694:Boolean = false;
      
      private var _SafeStr_9736:int;
      
      public function _SafeCls_5971()
      {
         super();
      }
      
      public function get location() : IVector3d
      {
         return _SafeStr_6704;
      }
      
      public function get targetId() : int
      {
         return _SafeStr_3207;
      }
      
      public function get targetCategory() : int
      {
         return _SafeStr_10014;
      }
      
      public function get targetObjectLoc() : IVector3d
      {
         return _SafeStr_9405;
      }
      
      public function get limitedLocationX() : Boolean
      {
         return _SafeStr_10052;
      }
      
      public function get limitedLocationY() : Boolean
      {
         return _SafeStr_9712;
      }
      
      public function get centeredLocX() : Boolean
      {
         return _SafeStr_9879;
      }
      
      public function get centeredLocY() : Boolean
      {
         return _SafeStr_9744;
      }
      
      public function get screenWd() : int
      {
         return _SafeStr_9508;
      }
      
      public function get screenHt() : int
      {
         return _SafeStr_9431;
      }
      
      public function get scale() : int
      {
         return _SafeStr_3537;
      }
      
      public function get roomWd() : int
      {
         return _SafeStr_10073;
      }
      
      public function get roomHt() : int
      {
         return _SafeStr_10083;
      }
      
      public function get geometryUpdateId() : int
      {
         return _SafeStr_8749;
      }
      
      public function get isMoving() : Boolean
      {
         if(_SafeStr_6749 != null && _SafeStr_6704 != null)
         {
            return true;
         }
         return false;
      }
      
      public function set targetId(param1:int) : void
      {
         _SafeStr_3207 = param1;
      }
      
      public function set targetObjectLoc(param1:IVector3d) : void
      {
         _SafeStr_9405.assign(param1);
      }
      
      public function set targetCategory(param1:int) : void
      {
         _SafeStr_10014 = param1;
      }
      
      public function set limitedLocationX(param1:Boolean) : void
      {
         _SafeStr_10052 = param1;
      }
      
      public function set limitedLocationY(param1:Boolean) : void
      {
         _SafeStr_9712 = param1;
      }
      
      public function set centeredLocX(param1:Boolean) : void
      {
         _SafeStr_9879 = param1;
      }
      
      public function set centeredLocY(param1:Boolean) : void
      {
         _SafeStr_9744 = param1;
      }
      
      public function set screenWd(param1:int) : void
      {
         _SafeStr_9508 = param1;
      }
      
      public function set screenHt(param1:int) : void
      {
         _SafeStr_9431 = param1;
      }
      
      public function set scale(param1:int) : void
      {
         if(_SafeStr_3537 != param1)
         {
            _SafeStr_3537 = param1;
            _SafeStr_8694 = true;
         }
      }
      
      public function set roomWd(param1:int) : void
      {
         _SafeStr_10073 = param1;
      }
      
      public function set roomHt(param1:int) : void
      {
         _SafeStr_10083 = param1;
      }
      
      public function set geometryUpdateId(param1:int) : void
      {
         _SafeStr_8749 = param1;
      }
      
      public function set target(param1:IVector3d) : void
      {
         var _loc2_:Vector3d = null;
         if(_SafeStr_6749 == null)
         {
            _SafeStr_6749 = new Vector3d();
         }
         if(_SafeStr_6749.x != param1.x || _SafeStr_6749.y != param1.y || _SafeStr_6749.z != param1.z)
         {
            _SafeStr_6749.assign(param1);
            _loc2_ = Vector3d.dif(_SafeStr_6749,_SafeStr_6704);
            _SafeStr_8198 = _loc2_.length;
            _SafeStr_8894 = true;
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_6749 = null;
         _SafeStr_6704 = null;
      }
      
      public function initializeLocation(param1:IVector3d) : void
      {
         if(_SafeStr_6704 != null)
         {
            return;
         }
         _SafeStr_6704 = new Vector3d();
         _SafeStr_6704.assign(param1);
      }
      
      public function resetLocation(param1:IVector3d) : void
      {
         if(_SafeStr_6704 == null)
         {
            _SafeStr_6704 = new Vector3d();
         }
         _SafeStr_6704.assign(param1);
      }
      
      public function update(param1:uint, param2:Number) : void
      {
         var _loc4_:Vector3d = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         if(_SafeStr_9736 > 0 && _SafeStr_6749 != null && _SafeStr_6704 != null)
         {
            if(_SafeStr_8694)
            {
               _SafeStr_8694 = false;
               _SafeStr_6704 = _SafeStr_6749;
               _SafeStr_6749 = null;
               return;
            }
            _loc4_ = Vector3d.dif(_SafeStr_6749,_SafeStr_6704);
            if(_loc4_.length > _SafeStr_8198)
            {
               _SafeStr_8198 = _loc4_.length;
            }
            if(_loc4_.length <= param2)
            {
               _SafeStr_6704 = _SafeStr_6749;
               _SafeStr_6749 = null;
               _SafeStr_8511 = 0;
            }
            else
            {
               _loc5_ = Math.sin(3.141592653589793 * _loc4_.length / _SafeStr_8198);
               _loc6_ = param2 * 0.5;
               _loc3_ = _SafeStr_8198 / 12;
               _loc7_ = _loc6_ + (_loc3_ - _loc6_) * _loc5_;
               if(_SafeStr_8894)
               {
                  if(_loc7_ < _SafeStr_8511)
                  {
                     _loc7_ = _SafeStr_8511;
                     if(_loc7_ > _loc4_.length)
                     {
                        _loc7_ = _loc4_.length;
                     }
                  }
                  else
                  {
                     _SafeStr_8894 = false;
                  }
               }
               _SafeStr_8511 = _loc7_;
               _loc4_.div(_loc4_.length);
               _loc4_.mul(_loc7_);
               _SafeStr_6704 = Vector3d.sum(_SafeStr_6704,_loc4_);
            }
         }
      }
      
      public function reset() : void
      {
         _SafeStr_8749 = -1;
      }
      
      public function activateFollowing(param1:int) : void
      {
         _SafeStr_9736 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5971 = "_-v1o"
 * @identifier _SafeStr_3207 = "_-aV"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_6704 = "_-ef"
 * @identifier _SafeStr_6749 = "_-DO"
 * @identifier _SafeStr_8198 = "_-tx"
 * @identifier _SafeStr_8511 = "_-c1w"
 * @identifier _SafeStr_8694 = "_-c1i"
 * @identifier _SafeStr_8749 = "_-Z1D"
 * @identifier _SafeStr_8894 = "_-y1C"
 * @identifier _SafeStr_9405 = "_-mr"
 * @identifier _SafeStr_9431 = "_-uf"
 * @identifier _SafeStr_9508 = "_-Hh"
 * @identifier _SafeStr_9712 = "_-sz"
 * @identifier _SafeStr_9736 = "_-J2"
 * @identifier _SafeStr_9744 = "_-i1c"
 * @identifier _SafeStr_9879 = "_-s1a"
 * @identifier _SafeStr_10014 = "_-F1D"
 * @identifier _SafeStr_10052 = "_-5S"
 * @identifier _SafeStr_10073 = "_-A2r"
 * @identifier _SafeStr_10083 = "_-L1x"
 */
