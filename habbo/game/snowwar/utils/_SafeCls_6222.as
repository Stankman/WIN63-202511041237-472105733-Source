package com.sulake.habbo.game.snowwar.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.game.snowwar.arena.IGameObject;
   
   public interface _SafeCls_6222 extends _SafeCls_47
   {
      
      function distanceTo(param1:_SafeCls_6222) : int;
      
      function directionTo(param1:_SafeCls_6222) : Direction8;
      
      function getNodeAt(param1:Direction8) : _SafeCls_6222;
      
      function directionIsBlocked(param1:Direction8, param2:IGameObject) : Boolean;
      
      function getPathCost(param1:Direction8, param2:IGameObject) : int;
      
      function set nodeDirection(param1:Direction8) : void;
      
      function get nodeDirection() : Direction8;
      
      function set parentNode(param1:_SafeCls_6222) : void;
      
      function get parentNode() : _SafeCls_6222;
      
      function set nodeCostFromStart(param1:int) : void;
      
      function get nodeCostFromStart() : int;
      
      function set nodeCostToGoal(param1:int) : void;
      
      function get nodeCostToGoal() : int;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6222 = "_-62z"
 */
