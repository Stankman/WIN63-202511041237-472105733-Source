package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.SelectorDefinition;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6174;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6156;
   
   public class SelectorTypes implements _SafeCls_6174
   {
      
      private var _SafeStr_6573:Array = [];
      
      public function SelectorTypes()
      {
         super();
         this._SafeStr_6573.push(new _SafeCls_6309());
         this._SafeStr_6573.push(new _SafeCls_6391());
         this._SafeStr_6573.push(new _SafeCls_6457());
         this._SafeStr_6573.push(new _SafeCls_6360());
         this._SafeStr_6573.push(new _SafeCls_6381());
         this._SafeStr_6573.push(new _SafeCls_6417());
         this._SafeStr_6573.push(new _SafeCls_6370());
         this._SafeStr_6573.push(new FurniInArea());
         this._SafeStr_6573.push(new _SafeCls_6425());
         this._SafeStr_6573.push(new UsersPerformingAction());
         this._SafeStr_6573.push(new _SafeCls_6356());
         this._SafeStr_6573.push(new UsersByName());
         this._SafeStr_6573.push(new _SafeCls_6349());
         this._SafeStr_6573.push(new UsersInArea());
         this._SafeStr_6573.push(new _SafeCls_6323());
         this._SafeStr_6573.push(new UsersInGroup());
         this._SafeStr_6573.push(new _SafeCls_6352());
         this._SafeStr_6573.push(new _SafeCls_6435());
         this._SafeStr_6573.push(new _SafeCls_6449());
         this._SafeStr_6573.push(new _SafeCls_6414());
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
         return "selector";
      }
      
      public function acceptTriggerable(param1:_SafeCls_1978) : Boolean
      {
         return param1 as SelectorDefinition != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeCls_6309 = "_-I15"
 * @identifier _SafeCls_6323 = "_-t1t"
 * @identifier _SafeCls_6349 = "_-H1f"
 * @identifier _SafeCls_6352 = "_-F10"
 * @identifier _SafeCls_6356 = "_-m"
 * @identifier _SafeCls_6360 = "_-FK"
 * @identifier _SafeCls_6370 = "_-K22"
 * @identifier _SafeCls_6381 = "_-7o"
 * @identifier _SafeCls_6391 = "_-4H"
 * @identifier _SafeCls_6414 = "_-xx"
 * @identifier _SafeCls_6417 = "_-K2i"
 * @identifier _SafeCls_6425 = "_-A2q"
 * @identifier _SafeCls_6435 = "_-kJ"
 * @identifier _SafeCls_6449 = "_-9Y"
 * @identifier _SafeCls_6457 = "_-vq"
 * @identifier _SafeStr_6573 = "_-u1"
 */
