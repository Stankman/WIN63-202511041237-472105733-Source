package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2025;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6174;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6156;
   
   public class ActionTypes implements _SafeCls_6174
   {
      
      private var _SafeStr_6573:Array = [];
      
      public function ActionTypes()
      {
         super();
         this._SafeStr_6573.push(new _SafeCls_6343());
         this._SafeStr_6573.push(new Reset());
         this._SafeStr_6573.push(new _SafeCls_6440());
         this._SafeStr_6573.push(new _SafeCls_6368());
         this._SafeStr_6573.push(new GiveScore());
         this._SafeStr_6573.push(new _SafeCls_6424());
         this._SafeStr_6573.push(new _SafeCls_6453());
         this._SafeStr_6573.push(new _SafeCls_6413());
         this._SafeStr_6573.push(new _SafeCls_6300());
         this._SafeStr_6573.push(new _SafeCls_6303());
         this._SafeStr_6573.push(new _SafeCls_6373());
         this._SafeStr_6573.push(new _SafeCls_6400());
         this._SafeStr_6573.push(new _SafeCls_6410());
         this._SafeStr_6573.push(new _SafeCls_6450());
         this._SafeStr_6573.push(new _SafeCls_6311());
         this._SafeStr_6573.push(new _SafeCls_6451());
         this._SafeStr_6573.push(new _SafeCls_6416());
         this._SafeStr_6573.push(new KickFromRoom());
         this._SafeStr_6573.push(new _SafeCls_6325());
         this._SafeStr_6573.push(new _SafeCls_6466());
         this._SafeStr_6573.push(new _SafeCls_6418());
         this._SafeStr_6573.push(new _SafeCls_6306());
         this._SafeStr_6573.push(new _SafeCls_6344());
         this._SafeStr_6573.push(new _SafeCls_6297());
         this._SafeStr_6573.push(new _SafeCls_6409());
         this._SafeStr_6573.push(new _SafeCls_6420());
         this._SafeStr_6573.push(new _SafeCls_6346());
         this._SafeStr_6573.push(new _SafeCls_6369());
         this._SafeStr_6573.push(new _SafeCls_6351());
         this._SafeStr_6573.push(new _SafeCls_6398());
         this._SafeStr_6573.push(new _SafeCls_6345());
         this._SafeStr_6573.push(new _SafeCls_6421());
         this._SafeStr_6573.push(new _SafeCls_6412());
         this._SafeStr_6573.push(new _SafeCls_6328());
         this._SafeStr_6573.push(new _SafeCls_6313());
         this._SafeStr_6573.push(new _SafeCls_6347());
         this._SafeStr_6573.push(new _SafeCls_6375());
         this._SafeStr_6573.push(new _SafeCls_6333());
         this._SafeStr_6573.push(new _SafeCls_6401());
         this._SafeStr_6573.push(new _SafeCls_6317());
         this._SafeStr_6573.push(new TeleportToRoom());
         this._SafeStr_6573.push(new _SafeCls_6337());
      }
      
      public function get types() : Array
      {
         return _SafeStr_6573;
      }
      
      public function getByCode(param1:int) : ActionType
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
         return param1 as _SafeCls_2025 != null;
      }
      
      public function getKey() : String
      {
         return "action";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_2025 = "_-I1b"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6174 = "_-Ad"
 * @identifier _SafeCls_6297 = "_-Fe"
 * @identifier _SafeCls_6300 = "_-DG"
 * @identifier _SafeCls_6303 = "_-j1o"
 * @identifier _SafeCls_6306 = "_-vt"
 * @identifier _SafeCls_6311 = "_-sd"
 * @identifier _SafeCls_6313 = "_-v1L"
 * @identifier _SafeCls_6317 = "_-R1u"
 * @identifier _SafeCls_6325 = "_-a7"
 * @identifier _SafeCls_6328 = "_-E1a"
 * @identifier _SafeCls_6333 = "_-81f"
 * @identifier _SafeCls_6337 = "_-01W"
 * @identifier _SafeCls_6343 = "_-Vm"
 * @identifier _SafeCls_6344 = "_-A2d"
 * @identifier _SafeCls_6345 = "_-z1z"
 * @identifier _SafeCls_6346 = "_-912"
 * @identifier _SafeCls_6347 = "_-52q"
 * @identifier _SafeCls_6351 = "_-i1H"
 * @identifier _SafeCls_6368 = "_-bs"
 * @identifier _SafeCls_6369 = "_-4N"
 * @identifier _SafeCls_6373 = "_-I14"
 * @identifier _SafeCls_6375 = "_-2J"
 * @identifier _SafeCls_6398 = "_-F24"
 * @identifier _SafeCls_6400 = "_-72x"
 * @identifier _SafeCls_6401 = "_-M1q"
 * @identifier _SafeCls_6409 = "_-Aa"
 * @identifier _SafeCls_6410 = "_-Z1Z"
 * @identifier _SafeCls_6412 = "_-L23"
 * @identifier _SafeCls_6413 = "_-c1t"
 * @identifier _SafeCls_6416 = "_-n14"
 * @identifier _SafeCls_6418 = "_-32w"
 * @identifier _SafeCls_6420 = "_-816"
 * @identifier _SafeCls_6421 = "_-a1i"
 * @identifier _SafeCls_6424 = "_-D2H"
 * @identifier _SafeCls_6440 = "_-uX"
 * @identifier _SafeCls_6450 = "_-hC"
 * @identifier _SafeCls_6451 = "_-L2x"
 * @identifier _SafeCls_6453 = "_-tB"
 * @identifier _SafeCls_6466 = "_-n1s"
 * @identifier _SafeStr_6573 = "_-u1"
 */
