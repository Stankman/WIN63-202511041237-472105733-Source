package com.sulake.habbo.game.snowwar.arena
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public interface ISynchronizedGameObject extends IGameObject, _SafeCls_47
   {
      
      function get isActive() : Boolean;
      
      function set isActive(param1:Boolean) : void;
      
      function get numberOfVariables() : int;
      
      function getVariable(param1:int) : int;
      
      function subturn(param1:_SafeCls_6194) : void;
      
      function onRemove() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6194 = "_-lv"
 */
