package com.sulake.core.window.theme
{
   import com.sulake.core.window.utils.*;
   import flash.utils.Dictionary;
   
   public class PropertyMap implements _SafeCls_6164
   {
      
      private var _SafeStr_8188:Dictionary = new Dictionary();
      
      public function PropertyMap()
      {
         super();
      }
      
      private function add(param1:String, param2:Object, param3:String, param4:Array = null) : void
      {
         _SafeStr_8188[param1] = new PropertyStruct(param1,param2,param3,false,param4);
      }
      
      public function addBoolean(param1:String, param2:Boolean) : void
      {
         add(param1,param2,"Boolean");
      }
      
      public function addInt(param1:String, param2:int) : void
      {
         add(param1,param2,"int");
      }
      
      public function addUint(param1:String, param2:uint) : void
      {
         add(param1,param2,"uint");
      }
      
      public function addHex(param1:String, param2:uint) : void
      {
         add(param1,param2,"hex");
      }
      
      public function addNumber(param1:String, param2:Number) : void
      {
         add(param1,param2,"Number");
      }
      
      public function addString(param1:String, param2:String) : void
      {
         add(param1,param2,"String");
      }
      
      public function addEnumeration(param1:String, param2:String, param3:Array) : void
      {
         add(param1,param2,"String",param3);
      }
      
      public function addArray(param1:String, param2:Array) : void
      {
         add(param1,param2,"Array");
      }
      
      public function _SafeStr_2484(param1:String) : PropertyStruct
      {
         return _SafeStr_8188[param1];
      }
      
      public function clone() : PropertyMap
      {
         var _loc1_:PropertyMap = new PropertyMap();
         for(var _loc2_ in _SafeStr_8188)
         {
            _loc1_._SafeStr_8188[_loc2_] = _SafeStr_8188[_loc2_];
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6164 = "_-l1b"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_8188 = "_-ha"
 */
