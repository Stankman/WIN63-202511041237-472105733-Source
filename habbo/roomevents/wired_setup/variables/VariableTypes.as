package com.sulake.habbo.roomevents.wired_setup.variables
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2061;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6174;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6156;
   
   public class VariableTypes implements _SafeCls_6174
   {
      
      private var _SafeStr_6573:Array = [];
      
      public function VariableTypes()
      {
         super();
         _SafeStr_6573.push(new _SafeCls_6427());
         _SafeStr_6573.push(new _SafeCls_6302());
         _SafeStr_6573.push(new _SafeCls_6354());
         _SafeStr_6573.push(new _SafeCls_6383());
         _SafeStr_6573.push(new ReferenceVariable());
         _SafeStr_6573.push(new _SafeCls_6294());
         _SafeStr_6573.push(new _SafeCls_6433());
         _SafeStr_6573.push(new _SafeCls_6299());
         _SafeStr_6573.push(new _SafeCls_6378());
      }
      
      public function getElementByCode(param1:int) : _SafeCls_6156
      {
         for each(var _loc2_ in _SafeStr_6573)
         {
            if(_loc2_.code == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getKey() : String
      {
         return "variable";
      }
      
      public function acceptTriggerable(param1:_SafeCls_1978) : Boolean
      {
         return param1 as _SafeCls_2061 != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_2061 = "_-U1i"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeCls_6294 = "_-Y18"
 * @identifier _SafeCls_6299 = "_-n1c"
 * @identifier _SafeCls_6302 = "_-11w"
 * @identifier _SafeCls_6354 = "_-m1S"
 * @identifier _SafeCls_6378 = "_-J17"
 * @identifier _SafeCls_6383 = "_-gK"
 * @identifier _SafeCls_6427 = "_-wZ"
 * @identifier _SafeCls_6433 = "_-kf"
 * @identifier _SafeStr_6573 = "_-u1"
 */
