package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1855 implements IMessageParser
   {
      
      private var _SafeStr_2558:int;
      
      public function _SafeCls_1855()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2558 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2558 = param1.readInteger();
         return true;
      }
      
      public function get allVariablesHash() : int
      {
         return _SafeStr_2558;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1855 = "_-N13"
 * @identifier _SafeStr_2558 = "_-O1I"
 */
