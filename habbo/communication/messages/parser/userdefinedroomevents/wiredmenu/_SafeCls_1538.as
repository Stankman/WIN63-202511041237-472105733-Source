package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1538 implements IMessageParser
   {
      
      private var _SafeStr_2557:int;
      
      private var _SafeStr_2666:int;
      
      private var _SafeStr_2705:String;
      
      public function _SafeCls_1538()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2557 = 0;
         _SafeStr_2666 = 0;
         _SafeStr_2705 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2557 = param1.readInteger();
         _SafeStr_2666 = param1.readInteger();
         _SafeStr_2705 = param1.readString();
         return true;
      }
      
      public function get modifyPermissionMask() : int
      {
         return _SafeStr_2557;
      }
      
      public function get readPermissionMask() : int
      {
         return _SafeStr_2666;
      }
      
      public function get timezone() : String
      {
         return _SafeStr_2705;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1538 = "_-ko"
 * @identifier _SafeStr_2557 = "_-G1e"
 * @identifier _SafeStr_2666 = "_-DA"
 * @identifier _SafeStr_2705 = "_-n1f"
 */
