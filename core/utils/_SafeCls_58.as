package com.sulake.core.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.Dictionary;
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   
   use namespace flash_proxy;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_58 extends Proxy implements _SafeCls_47
   {
      
      private var _length:uint;
      
      private var _SafeStr_2165:Dictionary;
      
      private var _SafeStr_2133:Array;
      
      private var _SafeStr_2159:Array;
      
      public function _SafeCls_58()
      {
         super();
         _length = 0;
         _SafeStr_2165 = new Dictionary();
         _SafeStr_2133 = [];
         _SafeStr_2159 = [];
      }
      
      public function get length() : uint
      {
         return _length;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2165 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_2165 = null;
         _length = 0;
         _SafeStr_2133 = null;
         _SafeStr_2159 = null;
      }
      
      public function reset() : void
      {
         _SafeStr_2165 = new Dictionary();
         _length = 0;
         _SafeStr_2133 = [];
         _SafeStr_2159 = [];
      }
      
      public function unshift(param1:*, param2:*) : Boolean
      {
         if(_SafeStr_2165[param1] != null)
         {
            return false;
         }
         _SafeStr_2165[param1] = param2;
         _SafeStr_2133.unshift(param2);
         _SafeStr_2159.unshift(param1);
         _length = _length + 1;
         return true;
      }
      
      public function add(param1:*, param2:*) : Boolean
      {
         if(_SafeStr_2165[param1] != null)
         {
            return false;
         }
         _SafeStr_2165[param1] = param2;
         _SafeStr_2133[_length] = param2;
         _SafeStr_2159[_length] = param1;
         _length = _length + 1;
         return true;
      }
      
      public function remove(param1:*) : *
      {
         var _loc2_:Object = _SafeStr_2165[param1];
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc3_:int = int(_SafeStr_2159.indexOf(param1));
         if(_loc3_ >= 0)
         {
            _SafeStr_2133.splice(_loc3_,1);
            _SafeStr_2159.splice(_loc3_,1);
            _length = _length - 1;
         }
         delete _SafeStr_2165[param1];
         return _loc2_;
      }
      
      public function getWithIndex(param1:int) : *
      {
         if(param1 < 0 || param1 >= _length)
         {
            return null;
         }
         return _SafeStr_2133[param1];
      }
      
      public function getKey(param1:int) : *
      {
         if(param1 < 0 || param1 >= _length)
         {
            return null;
         }
         return _SafeStr_2159[param1];
      }
      
      public function getKeys() : Array
      {
         return _SafeStr_2159.slice();
      }
      
      public function hasKey(param1:*) : Boolean
      {
         return _SafeStr_2159.indexOf(param1) > -1;
      }
      
      public function getValue(param1:*) : *
      {
         return _SafeStr_2165[param1];
      }
      
      public function getValues() : Array
      {
         return _SafeStr_2133.slice();
      }
      
      public function hasValue(param1:*) : Boolean
      {
         return _SafeStr_2133.indexOf(param1) > -1;
      }
      
      public function indexOf(param1:*) : int
      {
         return _SafeStr_2133.indexOf(param1);
      }
      
      public function concatenate(param1:_SafeCls_58) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:Array = param1._SafeStr_2159;
         for each(_loc3_ in _loc2_)
         {
            add(_loc3_,param1[_loc3_]);
         }
      }
      
      public function clone() : _SafeCls_58
      {
         var _loc1_:_SafeCls_58 = new _SafeCls_58();
         _loc1_.concatenate(this);
         return _loc1_;
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         if(param1 is QName)
         {
            param1 = QName(param1).localName;
         }
         return _SafeStr_2165[param1];
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         if(param1 is QName)
         {
            param1 = QName(param1).localName;
         }
         _SafeStr_2165[param1] = param2;
         var _loc3_:int = int(_SafeStr_2159.indexOf(param1));
         if(_loc3_ == -1)
         {
            _SafeStr_2133[_length] = param2;
            _SafeStr_2159[_length] = param1;
            _length = _length + 1;
         }
         else
         {
            _SafeStr_2133.splice(_loc3_,1,param2);
         }
      }
      
      override flash_proxy function nextNameIndex(param1:int) : int
      {
         return param1 < _length ? param1 + 1 : 0;
      }
      
      override flash_proxy function nextName(param1:int) : String
      {
         return _SafeStr_2159[param1 - 1];
      }
      
      override flash_proxy function nextValue(param1:int) : *
      {
         return _SafeStr_2133[param1 - 1];
      }
      
      override flash_proxy function callProperty(param1:*, ... rest) : *
      {
         return param1.localName == "toString" ? "Map" : null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2133 = "_-B0"
 * @identifier _SafeStr_2159 = "_-l1p"
 * @identifier _SafeStr_2165 = "_-o1q"
 */
