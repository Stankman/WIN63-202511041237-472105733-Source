package com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1302 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_2133:Array = [];
      
      public function _SafeCls_1302(param1:int, param2:Array, param3:Array, param4:String, param5:Array, param6:Array, param7:int, param8:Array, param9:Array)
      {
         super();
         _SafeStr_2133.push(param1);
         _SafeStr_2133.push(param2.length);
         for each(var _loc12_ in param2)
         {
            _SafeStr_2133.push(_loc12_);
         }
         _SafeStr_2133.push(param4);
         _SafeStr_2133.push(param5.length);
         for each(var _loc14_ in param5)
         {
            _SafeStr_2133.push(_loc14_);
         }
         _SafeStr_2133.push(param7);
         _SafeStr_2133.push(param8.length);
         for each(var _loc10_ in param8)
         {
            _SafeStr_2133.push(_loc10_);
         }
         _SafeStr_2133.push(param9.length);
         for each(var _loc15_ in param9)
         {
            _SafeStr_2133.push(_loc15_);
         }
         _SafeStr_2133.push(param3.length);
         for each(var _loc11_ in param3)
         {
            _SafeStr_2133.push(_loc11_);
         }
         _SafeStr_2133.push(param6.length);
         for each(var _loc13_ in param6)
         {
            _SafeStr_2133.push(_loc13_);
         }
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
 * @identifier _SafeCls_1302 = "_-J28"
 * @identifier _SafeStr_2133 = "_-B0"
 */
