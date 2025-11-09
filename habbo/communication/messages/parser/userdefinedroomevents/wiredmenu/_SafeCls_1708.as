package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_218._SafeCls_2032;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1708 implements IMessageParser
   {
      
      private var _SafeStr_2486:Vector.<_SafeCls_2032> = null;
      
      public function _SafeCls_1708()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2486 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2486 = new Vector.<_SafeCls_2032>();
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _SafeStr_2486.push(new _SafeCls_2032(param1));
            _loc3_ = 0 + 1;
         }
         return true;
      }
      
      public function get errors() : Vector.<_SafeCls_2032>
      {
         return _SafeStr_2486;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1708 = "_-tU"
 * @identifier _SafeCls_2032 = "_-X1e"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafeStr_2486 = "_-zO"
 */
