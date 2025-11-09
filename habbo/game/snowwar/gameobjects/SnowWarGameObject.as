package com.sulake.habbo.game.snowwar.gameobjects
{
   import com.sulake.habbo.game.snowwar._SafeCls_6195;
   import com.sulake.habbo.game.snowwar.arena.ISynchronizedGameObject;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.utils.Direction360;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_6469;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_6258;
   
   public class SnowWarGameObject implements ISynchronizedGameObject, _SafeCls_6258
   {
      
      protected var _active:Boolean = false;
      
      protected var _SafeStr_6975:int = -1;
      
      protected var _SafeStr_8781:Boolean = false;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function SnowWarGameObject(param1:int, param2:Boolean)
      {
         super();
         _SafeStr_6975 = param2 ? -param1 : param1;
         _SafeStr_8781 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get isActive() : Boolean
      {
         return _active;
      }
      
      public function set isActive(param1:Boolean) : void
      {
         this._active = param1;
      }
      
      public function get numberOfVariables() : int
      {
         return -1;
      }
      
      public function getVariable(param1:int) : int
      {
         return -1;
      }
      
      public function get gameObjectId() : int
      {
         return _SafeStr_6975;
      }
      
      public function set gameObjectId(param1:int) : void
      {
         _SafeStr_6975 = param1;
      }
      
      public function subturn(param1:_SafeCls_6194) : void
      {
      }
      
      public function get boundingType() : int
      {
         return 0;
      }
      
      public function get boundingData() : Array
      {
         return null;
      }
      
      public function get location3D() : Location3D
      {
         return null;
      }
      
      public function get direction360() : Direction360
      {
         return null;
      }
      
      public function get isGhost() : Boolean
      {
         return _SafeStr_8781;
      }
      
      public function get ghostObjectId() : int
      {
         return -(_SafeStr_6975 + 1);
      }
      
      public function onRemove() : void
      {
      }
      
      public function get collisionHeight() : int
      {
         return boundingData[0];
      }
      
      public function testSnowBallCollision(param1:SnowBallGameObject) : Boolean
      {
         return param1.location3D.z < collisionHeight && _SafeCls_6469.testForObjectToObjectCollision(this,param1);
      }
      
      public function onSnowBallHit(param1:_SafeCls_6195, param2:SnowBallGameObject) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafeCls_6258 = "_-ml"
 * @identifier _SafeCls_6469 = "_-Ct"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6975 = "_-D2C"
 * @identifier _SafeStr_8781 = "_-72Q"
 */
