package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1892 implements IMessageParser
   {
      
      private var _SafeStr_2633:Boolean;
      
      private var _SafeStr_2579:Boolean;
      
      public function _SafeCls_1892()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2633 = false;
         _SafeStr_2579 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2633 = param1.readBoolean();
         _SafeStr_2579 = param1.readBoolean();
         return true;
      }
      
      public function get canModify() : Boolean
      {
         return _SafeStr_2633;
      }
      
      public function get canRead() : Boolean
      {
         return _SafeStr_2579;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1892 = "_-zl"
 * @identifier _SafeStr_2579 = "_-G2V"
 * @identifier _SafeStr_2633 = "_-X1V"
 */
