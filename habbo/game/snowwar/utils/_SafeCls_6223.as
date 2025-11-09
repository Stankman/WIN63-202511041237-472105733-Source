package com.sulake.habbo.game.snowwar.utils
{
   import com.sulake.habbo.game.snowwar.arena.IGameObject;
   
   public class _SafeCls_6223 implements _SafeCls_6222
   {
      
      private var _referenceNumber:int = -1;
      
      private var _nodeDirection8:Direction8;
      
      private var _SafeStr_9400:_SafeCls_6222;
      
      private var _SafeStr_8392:int;
      
      private var _SafeStr_8475:int;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function _SafeCls_6223()
      {
         super();
      }
      
      public function dispose() : void
      {
         _nodeDirection8 = null;
         _SafeStr_9400 = null;
         _SafeStr_8392 = 0;
         _SafeStr_8475 = 0;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get nodeDirection() : Direction8
      {
         return _nodeDirection8;
      }
      
      public function set nodeDirection(param1:Direction8) : void
      {
         _nodeDirection8 = param1;
      }
      
      public function get parentNode() : _SafeCls_6222
      {
         return _SafeStr_9400;
      }
      
      public function set parentNode(param1:_SafeCls_6222) : void
      {
         this._SafeStr_9400 = param1;
      }
      
      public function get nodeCostToGoal() : int
      {
         return _SafeStr_8392;
      }
      
      public function set nodeCostToGoal(param1:int) : void
      {
         this._SafeStr_8392 = param1;
      }
      
      public function get nodeCostFromStart() : int
      {
         return _SafeStr_8475;
      }
      
      public function set nodeCostFromStart(param1:int) : void
      {
         this._SafeStr_8475 = param1;
      }
      
      public function compareTo(param1:_SafeCls_6223) : int
      {
         var _loc3_:int = _SafeStr_8475 + _SafeStr_8392;
         var _loc2_:int = param1._SafeStr_8475 + param1._SafeStr_8392;
         if(_loc3_ < _loc2_)
         {
            return -1;
         }
         if(_loc3_ > _loc2_)
         {
            return 1;
         }
         return 0;
      }
      
      public function distanceTo(param1:_SafeCls_6222) : int
      {
         return 0;
      }
      
      public function directionTo(param1:_SafeCls_6222) : Direction8
      {
         return null;
      }
      
      public function getNodeAt(param1:Direction8) : _SafeCls_6222
      {
         return null;
      }
      
      public function directionIsBlocked(param1:Direction8, param2:IGameObject) : Boolean
      {
         return false;
      }
      
      public function getPathCost(param1:Direction8, param2:IGameObject) : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6222 = "_-62z"
 * @identifier _SafeCls_6223 = "_-82U"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_8392 = "_-l7"
 * @identifier _SafeStr_8475 = "_-J2i"
 * @identifier _SafeStr_9400 = "_-N1a"
 */
