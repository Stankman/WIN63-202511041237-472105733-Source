package com.sulake.core.runtime
{
   import flash.utils.getQualifiedClassName;
   
   internal final class InterfaceStruct implements _SafeCls_47
   {
      
      private var _SafeStr_2420:IID;
      
      private var _iis:String;
      
      private var _SafeStr_2130:IUnknown;
      
      private var _SafeStr_2215:uint;
      
      public function InterfaceStruct(param1:IID, param2:IUnknown)
      {
         super();
         _SafeStr_2420 = param1;
         _iis = getQualifiedClassName(_SafeStr_2420);
         _SafeStr_2130 = param2;
         _SafeStr_2215 = 0;
      }
      
      public function get iid() : IID
      {
         return _SafeStr_2420;
      }
      
      public function get iis() : String
      {
         return _iis;
      }
      
      public function get unknown() : IUnknown
      {
         return _SafeStr_2130;
      }
      
      public function get references() : uint
      {
         return _SafeStr_2215;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2130 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_2420 = null;
         _iis = null;
         _SafeStr_2130 = null;
         _SafeStr_2215 = 0;
      }
      
      public function reserve() : uint
      {
         return ++_SafeStr_2215;
      }
      
      public function release() : uint
      {
         return references > 0 ? --_SafeStr_2215 : 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_2130 = "_-Z17"
 * @identifier _SafeStr_2215 = "_-H2l"
 * @identifier _SafeStr_2420 = "_-d1I"
 */
