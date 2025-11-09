package com.sulake.habbo.inventory.effects
{
   import com.sulake.habbo.inventory.common.IThumbListDataProvider;
   
   public class EffectListProxy implements IThumbListDataProvider
   {
      
      private var _SafeStr_6558:EffectsModel;
      
      private var _SafeStr_3352:int;
      
      public function EffectListProxy(param1:EffectsModel, param2:int)
      {
         super();
         _SafeStr_6558 = param1;
         _SafeStr_3352 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_6558 = null;
      }
      
      public function getDrawableList() : Array
      {
         return _SafeStr_6558.getEffects(_SafeStr_3352);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3352 = "_-81C"
 * @identifier _SafeStr_6558 = "_-b1t"
 */
