package com.sulake.habbo.communication.messages.parser.landingview
{
   import _SafePkg_228._SafeCls_2063;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1764 implements IMessageParser
   {
      
      private var _SafeStr_2895:Array;
      
      public function _SafeCls_1764()
      {
         super();
      }
      
      public function get articles() : Array
      {
         return _SafeStr_2895;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2895 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_2895.push(new _SafeCls_2063(param1));
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1764 = "_-31D"
 * @identifier _SafeCls_2063 = "_-u1T"
 * @identifier _SafePkg_228 = "_-EO"
 * @identifier _SafeStr_2895 = "_-UO"
 */
