package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2073;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6174;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6156;
   
   public class AddonTypes implements _SafeCls_6174
   {
      
      private var _SafeStr_6573:Array = [];
      
      public function AddonTypes()
      {
         super();
         this._SafeStr_6573.push(new _SafeCls_6326());
         this._SafeStr_6573.push(new _SafeCls_6437());
         this._SafeStr_6573.push(new _SafeCls_6388());
         this._SafeStr_6573.push(new _SafeCls_6439());
         this._SafeStr_6573.push(new NoMoveAnimation());
         this._SafeStr_6573.push(new _SafeCls_6455());
         this._SafeStr_6573.push(new CarryUsers());
         this._SafeStr_6573.push(new AnimationTime());
         this._SafeStr_6573.push(new _SafeCls_6295());
         this._SafeStr_6573.push(new _SafeCls_6426());
         this._SafeStr_6573.push(new _SafeCls_6386());
         this._SafeStr_6573.push(new _SafeCls_6339());
         this._SafeStr_6573.push(new _SafeCls_6432());
         this._SafeStr_6573.push(new _SafeCls_6384());
         this._SafeStr_6573.push(new _SafeCls_6324());
         this._SafeStr_6573.push(new _SafeCls_6342());
         this._SafeStr_6573.push(new _SafeCls_6387());
         this._SafeStr_6573.push(new _SafeCls_6372());
         this._SafeStr_6573.push(new _SafeCls_6447());
         this._SafeStr_6573.push(new GlobalPlaceholderAddon());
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
         return "addon";
      }
      
      public function acceptTriggerable(param1:_SafeCls_1978) : Boolean
      {
         return param1 as _SafeCls_2073 != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_2073 = "_-5j"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeCls_6295 = "_-Sl"
 * @identifier _SafeCls_6324 = "_-G2M"
 * @identifier _SafeCls_6326 = "_-Ko"
 * @identifier _SafeCls_6339 = "_-8u"
 * @identifier _SafeCls_6342 = "_-m1P"
 * @identifier _SafeCls_6372 = "_-Y1T"
 * @identifier _SafeCls_6384 = "_-b13"
 * @identifier _SafeCls_6386 = "_-g1h"
 * @identifier _SafeCls_6387 = "_-Y1B"
 * @identifier _SafeCls_6388 = "_-B2A"
 * @identifier _SafeCls_6426 = "_-gG"
 * @identifier _SafeCls_6432 = "_-611"
 * @identifier _SafeCls_6437 = "_-J27"
 * @identifier _SafeCls_6439 = "_-a1J"
 * @identifier _SafeCls_6447 = "_-e3"
 * @identifier _SafeCls_6455 = "_-v1T"
 * @identifier _SafeStr_6573 = "_-u1"
 */
