package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   
   public class HumanThrowsSnowballAtHumanEvent extends _SafeCls_6220
   {
      
      private var _SafeStr_7905:HumanGameObject;
      
      private var _SafeStr_8255:HumanGameObject;
      
      private var _SafeStr_3388:int;
      
      public function HumanThrowsSnowballAtHumanEvent(param1:HumanGameObject, param2:HumanGameObject, param3:int)
      {
         super();
         _SafeStr_7905 = param1;
         _SafeStr_8255 = param2;
         _SafeStr_3388 = param3;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7905 = null;
         _SafeStr_8255 = null;
         _SafeStr_3388 = 0;
      }
      
      override public function apply(param1:_SafeCls_6194) : void
      {
         human.throwSnowball(_SafeStr_8255.currentLocation.x,_SafeStr_8255.currentLocation.y);
         human.startThrowTimer();
         SnowWarEngine.playSound("HBSTG_snowwar_throw");
      }
      
      public function get human() : HumanGameObject
      {
         return _SafeStr_7905;
      }
      
      public function get targetHuman() : HumanGameObject
      {
         return _SafeStr_8255;
      }
      
      public function get trajectory() : int
      {
         return _SafeStr_3388;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6220 = "_-Q1U"
 * @identifier _SafeStr_3388 = "_-w16"
 * @identifier _SafeStr_7905 = "_-I10"
 * @identifier _SafeStr_8255 = "_-r1g"
 */
