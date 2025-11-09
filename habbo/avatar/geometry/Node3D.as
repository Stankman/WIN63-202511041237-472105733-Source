package com.sulake.habbo.avatar.geometry
{
   public class Node3D
   {
      
      private var _SafeStr_2734:Vector3D;
      
      private var _SafeStr_8879:Vector3D = new Vector3D();
      
      private var _SafeStr_9776:Boolean = false;
      
      public function Node3D(param1:Number, param2:Number, param3:Number)
      {
         super();
         _SafeStr_2734 = new Vector3D(param1,param2,param3);
         if(param1 != 0 || param2 != 0 || param3 != 0)
         {
            _SafeStr_9776 = true;
         }
      }
      
      public function get location() : Vector3D
      {
         return _SafeStr_2734;
      }
      
      public function get transformedLocation() : Vector3D
      {
         return _SafeStr_8879;
      }
      
      public function applyTransform(param1:Matrix4x4) : void
      {
         if(_SafeStr_9776)
         {
            _SafeStr_8879 = param1.vectorMultiplication(_SafeStr_2734);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2734 = "_-11y"
 * @identifier _SafeStr_8879 = "_-KQ"
 * @identifier _SafeStr_9776 = "_-3D"
 */
