package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballGivingGameObject;
   
   public class HumanGetsSnowballsFromMachineEvent extends _SafeCls_6220
   {
      
      private var _SafeStr_7905:HumanGameObject;
      
      private var _SafeStr_8504:SnowballGivingGameObject;
      
      public function HumanGetsSnowballsFromMachineEvent(param1:HumanGameObject, param2:SnowballGivingGameObject)
      {
         super();
         _SafeStr_7905 = param1;
         _SafeStr_8504 = param2;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7905 = null;
         _SafeStr_8504 = null;
      }
      
      override public function apply(param1:_SafeCls_6194) : void
      {
         var _loc3_:int = 0;
         var _loc2_:HumanGameObject = null;
         var _loc4_:int = _SafeStr_7905.getRemainingSnowballCapacity();
         if(_loc4_ > 0)
         {
            _loc3_ = _SafeStr_8504.pickupSnowballs(1);
            if(_loc3_ > 0)
            {
               _SafeStr_7905.addSnowballs(_loc3_);
               _loc2_ = param1.getGameObject(_SafeStr_7905.ghostObjectId) as HumanGameObject;
               if(_loc2_)
               {
                  _loc2_.addSnowballs(_loc3_);
               }
               SnowWarEngine.playSound("HBSTG_snowwar_get_snowball");
            }
         }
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
 * @identifier _SafeStr_8504 = "_-H2z"
 */
