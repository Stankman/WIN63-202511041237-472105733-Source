package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_58;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1544 implements IMessageParser
   {
      
      private var _SafeStr_2629:int;
      
      private var _SafeStr_2525:String;
      
      private var _SafeStr_2158:_SafeCls_58;
      
      public function _SafeCls_1544()
      {
         super();
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_2629;
      }
      
      public function get description() : String
      {
         return _SafeStr_2525;
      }
      
      public function get data() : _SafeCls_58
      {
         return _SafeStr_2158;
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_2158 != null)
         {
            _SafeStr_2158.dispose();
         }
         _SafeStr_2158 = null;
         _SafeStr_2629 = -1;
         _SafeStr_2525 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2158 = new _SafeCls_58();
         _SafeStr_2629 = param1.readInteger();
         _SafeStr_2525 = param1.readString();
         var _loc3_:int = param1.readInteger();
         var _loc4_:int = 0;
         while(0 < _loc3_)
         {
            var _loc2_:int = param1.readInteger();
            var _loc5_:String = param1.readString();
            _SafeStr_2158.add(0,null);
            _loc4_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_1544 = "_-M1v"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2525 = "_-61b"
 * @identifier _SafeStr_2629 = "_-E1c"
 */
