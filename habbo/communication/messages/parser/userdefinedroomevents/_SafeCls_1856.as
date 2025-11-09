package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1856 implements IMessageParser
   {
      
      private var _SafeStr_2809:Boolean;
      
      public function _SafeCls_1856()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2809 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2809 = param1.readBoolean();
         return true;
      }
      
      public function get hasClickUserWired() : Boolean
      {
         return _SafeStr_2809;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1856 = "_-gc"
 * @identifier _SafeStr_2809 = "_-oa"
 */
