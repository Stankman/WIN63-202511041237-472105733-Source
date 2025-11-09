package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   
   public class HumanThrowsSnowballAtPositionEvent extends _SafeCls_6220
   {
      
      private var _SafeStr_7905:HumanGameObject;
      
      private var _SafeStr_3200:int;
      
      private var _SafeStr_3298:int;
      
      private var _SafeStr_3388:int;
      
      public function HumanThrowsSnowballAtPositionEvent(param1:HumanGameObject, param2:int, param3:int, param4:int)
      {
         super();
         this._SafeStr_7905 = param1;
         this._SafeStr_3200 = param2;
         this._SafeStr_3298 = param3;
         this._SafeStr_3388 = param4;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7905 = null;
      }
      
      override public function apply(param1:_SafeCls_6194) : void
      {
         human.throwSnowball(targetX,targetY);
         human.startThrowTimer();
         SnowWarEngine.playSound("HBSTG_snowwar_throw");
      }
      
      public function get human() : HumanGameObject
      {
         return _SafeStr_7905;
      }
      
      public function get targetX() : int
      {
         return _SafeStr_3200;
      }
      
      public function get targetY() : int
      {
         return _SafeStr_3298;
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
 * @identifier _SafeStr_3200 = "_-h7"
 * @identifier _SafeStr_3298 = "_-jL"
 * @identifier _SafeStr_3388 = "_-w16"
 * @identifier _SafeStr_7905 = "_-I10"
 */
