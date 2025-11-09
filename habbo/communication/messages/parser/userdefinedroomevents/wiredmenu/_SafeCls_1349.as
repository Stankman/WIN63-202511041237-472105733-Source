package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_218.WiredObjectInspectionData;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_1349 implements IMessageParser
   {
      
      private var _SafeStr_2158:WiredObjectInspectionData;
      
      public function _SafeCls_1349()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2158 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2158 = new WiredObjectInspectionData(param1);
         return true;
      }
      
      public function get data() : WiredObjectInspectionData
      {
         return _SafeStr_2158;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1349 = "_-OZ"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafeStr_2158 = "_-G1A"
 */
