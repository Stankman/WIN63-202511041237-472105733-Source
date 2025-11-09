package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1979;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6174;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6156;
   
   public class ConditionTypes implements _SafeCls_6174
   {
      
      private var _SafeStr_6573:Array = [];
      
      public function ConditionTypes()
      {
         super();
         this._SafeStr_6573.push(new _SafeCls_6380());
         this._SafeStr_6573.push(new FurnisHaveAvatars());
         this._SafeStr_6573.push(new FurnisHaveNoAvatars());
         this._SafeStr_6573.push(new _SafeCls_6321());
         this._SafeStr_6573.push(new _SafeCls_6411());
         this._SafeStr_6573.push(new _SafeCls_6366());
         this._SafeStr_6573.push(new _SafeCls_6316());
         this._SafeStr_6573.push(new _SafeCls_6365());
         this._SafeStr_6573.push(new HasStackedFurnis());
         this._SafeStr_6573.push(new _SafeCls_6442());
         this._SafeStr_6573.push(new _SafeCls_6353());
         this._SafeStr_6573.push(new _SafeCls_6390());
         this._SafeStr_6573.push(new _SafeCls_6329());
         this._SafeStr_6573.push(new _SafeCls_6377());
         this._SafeStr_6573.push(new DontHaveStackedFurnis());
         this._SafeStr_6573.push(new _SafeCls_6428());
         this._SafeStr_6573.push(new _SafeCls_6336());
         this._SafeStr_6573.push(new _SafeCls_6340());
         this._SafeStr_6573.push(new _SafeCls_6332());
         this._SafeStr_6573.push(new _SafeCls_6452());
         this._SafeStr_6573.push(new _SafeCls_6402());
         this._SafeStr_6573.push(new ActorIsPerformingAction());
         this._SafeStr_6573.push(new TeamHasScore());
         this._SafeStr_6573.push(new _SafeCls_6315());
         this._SafeStr_6573.push(new _SafeCls_6334());
         this._SafeStr_6573.push(new _SafeCls_6361());
         this._SafeStr_6573.push(new _SafeCls_6444());
         this._SafeStr_6573.push(new _SafeCls_6430());
         this._SafeStr_6573.push(new _SafeCls_6415());
         this._SafeStr_6573.push(new _SafeCls_6371());
         this._SafeStr_6573.push(new _SafeCls_6403());
         this._SafeStr_6573.push(new _SafeCls_6465());
      }
      
      public function get types() : Array
      {
         return _SafeStr_6573;
      }
      
      public function getByCode(param1:int) : _SafeCls_6314
      {
         for each(var _loc2_ in _SafeStr_6573)
         {
            if(_loc2_.code == param1)
            {
               return _loc2_;
            }
            if(_loc2_.negativeCode == param1)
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
         return param1 as _SafeCls_1979 != null;
      }
      
      public function getKey() : String
      {
         return "condition";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_1979 = "_-ZM"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeCls_6314 = "_-B2h"
 * @identifier _SafeCls_6315 = "_-I9"
 * @identifier _SafeCls_6316 = "_-B1a"
 * @identifier _SafeCls_6321 = "_-12F"
 * @identifier _SafeCls_6329 = "_-s14"
 * @identifier _SafeCls_6332 = "_-Bg"
 * @identifier _SafeCls_6334 = "_-T18"
 * @identifier _SafeCls_6336 = "_-uy"
 * @identifier _SafeCls_6340 = "_-D2P"
 * @identifier _SafeCls_6353 = "_-K16"
 * @identifier _SafeCls_6361 = "_-y1h"
 * @identifier _SafeCls_6365 = "_-7c"
 * @identifier _SafeCls_6366 = "_-A2I"
 * @identifier _SafeCls_6371 = "_-Gg"
 * @identifier _SafeCls_6377 = "_-D1i"
 * @identifier _SafeCls_6380 = "_-XL"
 * @identifier _SafeCls_6390 = "_-c1T"
 * @identifier _SafeCls_6402 = "_-N2U"
 * @identifier _SafeCls_6403 = "_-Xf"
 * @identifier _SafeCls_6411 = "_-6T"
 * @identifier _SafeCls_6415 = "_-6n"
 * @identifier _SafeCls_6428 = "_-A2w"
 * @identifier _SafeCls_6430 = "_-es"
 * @identifier _SafeCls_6442 = "_-N1"
 * @identifier _SafeCls_6444 = "_-D2V"
 * @identifier _SafeCls_6452 = "_-01Z"
 * @identifier _SafeCls_6465 = "_-J1l"
 * @identifier _SafeStr_6573 = "_-u1"
 */
