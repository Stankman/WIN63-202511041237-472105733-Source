package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   
   public class HumanStartsToMakeASnowballEvent extends _SafeCls_6220
   {
      
      private var _SafeStr_7905:HumanGameObject;
      
      public function HumanStartsToMakeASnowballEvent(param1:HumanGameObject)
      {
         super();
         _SafeStr_7905 = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7905 = null;
      }
      
      override public function apply(param1:_SafeCls_6194) : void
      {
         _SafeStr_7905.startMakingSnowball();
      }
      
      public function get human() : HumanGameObject
      {
         return _SafeStr_7905;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6220 = "_-Q1U"
 * @identifier _SafeStr_7905 = "_-I10"
 */
