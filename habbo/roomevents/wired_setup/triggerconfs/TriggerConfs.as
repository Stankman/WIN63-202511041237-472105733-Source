package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2024;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6174;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6156;
   
   public class TriggerConfs implements _SafeCls_6174
   {
      
      private var _SafeStr_6642:Array = [];
      
      public function TriggerConfs()
      {
         super();
         this._SafeStr_6642.push(new _SafeCls_6379());
         this._SafeStr_6642.push(new _SafeCls_6399());
         this._SafeStr_6642.push(new _SafeCls_6446());
         this._SafeStr_6642.push(new _SafeCls_6394());
         this._SafeStr_6642.push(new _SafeCls_6438());
         this._SafeStr_6642.push(new _SafeCls_6304());
         this._SafeStr_6642.push(new AvatarEntersRoom());
         this._SafeStr_6642.push(new _SafeCls_6322());
         this._SafeStr_6642.push(new _SafeCls_6335());
         this._SafeStr_6642.push(new ScoreAchieved());
         this._SafeStr_6642.push(new _SafeCls_6330());
         this._SafeStr_6642.push(new _SafeCls_6397());
         this._SafeStr_6642.push(new _SafeCls_6305());
         this._SafeStr_6642.push(new _SafeCls_6436());
         this._SafeStr_6642.push(new _SafeCls_6395());
         this._SafeStr_6642.push(new ClockReachTime());
         this._SafeStr_6642.push(new PerformAction());
         this._SafeStr_6642.push(new _SafeCls_6367());
         this._SafeStr_6642.push(new _SafeCls_6419());
         this._SafeStr_6642.push(new _SafeCls_6464());
         this._SafeStr_6642.push(new _SafeCls_6461());
         this._SafeStr_6642.push(new _SafeCls_6312());
         this._SafeStr_6642.push(new VariableUpdate());
         this._SafeStr_6642.push(new AvatarLeavesRoom());
         this._SafeStr_6642.push(new _SafeCls_6389());
      }
      
      public function get confs() : Array
      {
         return _SafeStr_6642;
      }
      
      public function getByCode(param1:int) : _SafeCls_6291
      {
         for each(var _loc2_ in _SafeStr_6642)
         {
            if(_loc2_.code == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getElementByCode(param1:int) : _SafeCls_6156
      {
         return getByCode(param1);
      }
      
      public function acceptTriggerable(param1:_SafeCls_1978) : Boolean
      {
         return param1 as _SafeCls_2024 != null;
      }
      
      public function getKey() : String
      {
         return "trigger";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_2024 = "_-XE"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeCls_6291 = "_-21d"
 * @identifier _SafeCls_6304 = "_-62d"
 * @identifier _SafeCls_6305 = "_-r1"
 * @identifier _SafeCls_6312 = "_-nA"
 * @identifier _SafeCls_6322 = "_-C13"
 * @identifier _SafeCls_6330 = "_-hi"
 * @identifier _SafeCls_6335 = "_-42I"
 * @identifier _SafeCls_6367 = "_-KS"
 * @identifier _SafeCls_6379 = "_-r1K"
 * @identifier _SafeCls_6389 = "_-7A"
 * @identifier _SafeCls_6394 = "_-R1e"
 * @identifier _SafeCls_6395 = "_-01w"
 * @identifier _SafeCls_6397 = "_-316"
 * @identifier _SafeCls_6399 = "_-lB"
 * @identifier _SafeCls_6419 = "_-d2"
 * @identifier _SafeCls_6436 = "_-KI"
 * @identifier _SafeCls_6438 = "_-kH"
 * @identifier _SafeCls_6446 = "_-rr"
 * @identifier _SafeCls_6461 = "_-Tv"
 * @identifier _SafeCls_6464 = "_-KV"
 * @identifier _SafeStr_6642 = "_-9k"
 */
