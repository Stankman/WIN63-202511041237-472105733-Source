package com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_882 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_2133:Array = [];
      
      public function _SafeCls_882(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean)
      {
         super();
         _SafeStr_2133.push(param1);
         _SafeStr_2133.push(param2);
         _SafeStr_2133.push(param3);
         _SafeStr_2133.push(0);
         _SafeStr_2133.push(param4);
         _SafeStr_2133.push(param5);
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
 * @identifier _SafeCls_882 = "_-b1s"
 * @identifier _SafeStr_2133 = "_-B0"
 */
