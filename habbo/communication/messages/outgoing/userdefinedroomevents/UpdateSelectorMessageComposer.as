package com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   public class UpdateSelectorMessageComposer implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_2133:Array = [];
      
      public function UpdateSelectorMessageComposer(param1:int, param2:Array, param3:Array, param4:String, param5:Array, param6:Array, param7:Boolean, param8:Boolean, param9:Array, param10:Array)
      {
         super();
         _SafeStr_2133.push(param1);
         _SafeStr_2133.push(param2.length);
         for each(var _loc13_ in param2)
         {
            _SafeStr_2133.push(_loc13_);
         }
         _SafeStr_2133.push(param4);
         _SafeStr_2133.push(param5.length);
         for each(var _loc15_ in param5)
         {
            _SafeStr_2133.push(_loc15_);
         }
         _SafeStr_2133.push(param7);
         _SafeStr_2133.push(param8);
         _SafeStr_2133.push(param9.length);
         for each(var _loc11_ in param9)
         {
            _SafeStr_2133.push(_loc11_);
         }
         _SafeStr_2133.push(param10.length);
         for each(var _loc16_ in param10)
         {
            _SafeStr_2133.push(_loc16_);
         }
         _SafeStr_2133.push(param3.length);
         for each(var _loc12_ in param3)
         {
            _SafeStr_2133.push(_loc12_);
         }
         _SafeStr_2133.push(param6.length);
         for each(var _loc14_ in param6)
         {
            _SafeStr_2133.push(_loc14_);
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
 * @identifier _SafeStr_2133 = "_-B0"
 */
