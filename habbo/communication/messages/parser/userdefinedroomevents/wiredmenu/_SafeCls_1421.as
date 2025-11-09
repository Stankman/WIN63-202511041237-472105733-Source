package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_2089.VariableInfoAndHolders;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1421 implements IMessageParser
   {
      
      private var _SafeStr_2535:VariableInfoAndHolders;
      
      public function _SafeCls_1421()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2535 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         param1.readInteger();
         _SafeStr_2535 = new VariableInfoAndHolders(param1);
         return true;
      }
      
      public function get variableInfoAndHolders() : VariableInfoAndHolders
      {
         return _SafeStr_2535;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1421 = "_-s1V"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_2535 = "_-CY"
 */
