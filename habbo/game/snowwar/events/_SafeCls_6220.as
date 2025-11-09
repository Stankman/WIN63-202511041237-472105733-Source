package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena.ISynchronizedGameEvent;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   
   public class _SafeCls_6220 implements ISynchronizedGameEvent
   {
      
      private var _SafeStr_2472:Boolean = false;
      
      public function _SafeCls_6220()
      {
         super();
      }
      
      public function apply(param1:_SafeCls_6194) : void
      {
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6220 = "_-Q1U"
 * @identifier _SafeStr_2472 = "_-71o"
 */
