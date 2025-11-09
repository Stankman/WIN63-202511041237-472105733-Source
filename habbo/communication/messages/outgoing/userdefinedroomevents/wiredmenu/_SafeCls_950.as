package com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_950 implements IMessageComposer, _SafeCls_47
   {
      
      public static const _SafeStr_4211:int = 0;
      
      public static const _SafeStr_3900:int = 1;
      
      public static const _SafeStr_4241:int = 2;
      
      private var _SafeStr_2133:Array = [];
      
      public function _SafeCls_950(param1:int, param2:int, param3:String, param4:int, param5:int)
      {
         super();
         _SafeStr_2133.push(param1);
         _SafeStr_2133.push(param2);
         _SafeStr_2133.push(param3);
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
 * @identifier _SafeCls_950 = "_-o1v"
 * @identifier _SafeStr_2133 = "_-B0"
 * @identifier _SafeStr_3900 = "_-91J"
 * @identifier _SafeStr_4211 = "_-k1m"
 * @identifier _SafeStr_4241 = "_-v1N"
 */
