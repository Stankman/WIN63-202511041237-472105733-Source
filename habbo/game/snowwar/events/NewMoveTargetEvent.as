package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   
   public class NewMoveTargetEvent extends _SafeCls_6220
   {
      
      private var _humanGameObject:HumanGameObject;
      
      private var _SafeStr_2146:int;
      
      private var _SafeStr_2143:int;
      
      public function NewMoveTargetEvent(param1:HumanGameObject, param2:int, param3:int)
      {
         super();
         this._humanGameObject = param1;
         this._SafeStr_2146 = param2;
         this._SafeStr_2143 = param3;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _humanGameObject = null;
      }
      
      override public function apply(param1:_SafeCls_6194) : void
      {
         _humanGameObject.changeMoveTarget(_SafeStr_2146,_SafeStr_2143);
      }
      
      public function get humanGameObject() : HumanGameObject
      {
         return _humanGameObject;
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6220 = "_-Q1U"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 */
