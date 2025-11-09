package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballMachineGameObject;
   
   public class MachineCreatesSnowballEvent extends _SafeCls_6220
   {
      
      private var _SafeStr_8504:SnowballMachineGameObject;
      
      public function MachineCreatesSnowballEvent(param1:SnowballMachineGameObject)
      {
         super();
         _SafeStr_8504 = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_8504 = null;
      }
      
      override public function apply(param1:_SafeCls_6194) : void
      {
         if(_SafeStr_8504)
         {
            _SafeStr_8504.createSnowball();
         }
         else
         {
            HabboGamesCom.log("Too early for this stuff..");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6220 = "_-Q1U"
 * @identifier _SafeStr_8504 = "_-H2z"
 */
