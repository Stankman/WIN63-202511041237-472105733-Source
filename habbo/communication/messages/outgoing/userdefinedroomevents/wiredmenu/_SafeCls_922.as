package com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_922 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_2133:Array = [];
      
      public function _SafeCls_922(param1:int, param2:int, param3:String)
      {
         super();
         _SafeStr_2133.push(param1);
         _SafeStr_2133.push(param2);
         _SafeStr_2133.push(param3);
      }
      
      public function getMessageArray() : Array
      {
         return this._SafeStr_2133;
      }
      
      public function dispose() : void
      {
         this._SafeStr_2133 = null;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_922 = "_-Jw"
 * @identifier _SafeStr_2133 = "_-B0"
 */
