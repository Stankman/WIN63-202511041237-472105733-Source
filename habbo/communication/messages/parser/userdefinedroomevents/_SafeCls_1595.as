package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1595 implements IMessageParser
   {
      
      private var _index:int;
      
      private var _SafeStr_2683:Boolean;
      
      public function _SafeCls_1595()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _index = 0;
         _SafeStr_2683 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _index = param1.readInteger();
         _SafeStr_2683 = param1.readBoolean();
         return true;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get openMenu() : Boolean
      {
         return _SafeStr_2683;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1595 = "_-nd"
 * @identifier _SafeStr_2683 = "_-Kg"
 */
