package com.sulake.habbo.game.snowwar.gameobjects
{
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_6195;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.utils.Direction360;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   
   public class SnowballGivingGameObject extends SnowWarGameObject
   {
      
      protected var _SafeStr_8859:int;
      
      protected var _SafeStr_6693:int;
      
      protected var _SafeStr_6623:Tile;
      
      public function SnowballGivingGameObject(param1:int, param2:int, param3:Tile, param4:int)
      {
         super(param1,false);
         _active = true;
         _SafeStr_6693 = param2;
         _SafeStr_6623 = param3;
         _SafeStr_8859 = param4;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_6623 = null;
      }
      
      override public function get direction360() : Direction360
      {
         return null;
      }
      
      override public function get boundingType() : int
      {
         return 2;
      }
      
      override public function get location3D() : Location3D
      {
         return _SafeStr_6623.location;
      }
      
      public function get fuseObjectId() : int
      {
         return _SafeStr_8859;
      }
      
      public function get snowballCount() : int
      {
         return _SafeStr_6693;
      }
      
      override public function subturn(param1:_SafeCls_6194) : void
      {
      }
      
      public function pickupSnowballs(param1:int) : int
      {
         if(_SafeStr_6693 < param1)
         {
            param1 = _SafeStr_6693;
         }
         _SafeStr_6693 -= param1;
         onSnowballPickup();
         return param1;
      }
      
      override public function onSnowBallHit(param1:_SafeCls_6195, param2:SnowBallGameObject) : void
      {
      }
      
      protected function onSnowballPickup() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafeStr_6623 = "_-my"
 * @identifier _SafeStr_6693 = "_-42x"
 * @identifier _SafeStr_8859 = "_-J21"
 */
