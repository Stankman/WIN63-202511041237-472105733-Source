package com.sulake.habbo.game.snowwar.gameobjects
{
   import _SafePkg_2106.SnowballPileGameObjectData;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_6195;
   
   public class SnowballPileGameObject extends SnowballGivingGameObject
   {
      
      private static const BOUNDING_DATA_PER_SNOWBALL:int = 100;
      
      private var _SafeStr_8917:Array;
      
      private var _maxSnowballs:int;
      
      public function SnowballPileGameObject(param1:SnowballPileGameObjectData, param2:_SafeCls_6195)
      {
         super(param1.id,param1.snowballCount,param2.getTileAt(Tile.convertToTileX(param1.locationX3D),Tile.convertToTileY(param1.locationY3D)),param1.fuseObjectId);
         _maxSnowballs = param1.maxSnowballs;
         if(_SafeStr_6693 > 0)
         {
            param2.addGameObjectToTile(this);
         }
         _SafeStr_8917 = [_SafeStr_6693 * 100];
      }
      
      override public function get numberOfVariables() : int
      {
         return 7;
      }
      
      override public function getVariable(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 3;
            case 1:
               return _SafeStr_6975;
            case 2:
               return _SafeStr_6623.location.x;
            case 3:
               return _SafeStr_6623.location.y;
            case 4:
               return _maxSnowballs;
            case 5:
               return _SafeStr_6693;
            case 6:
               return _SafeStr_8859;
            default:
               throw new Exception("No such variable:" + param1);
         }
      }
      
      override public function get boundingData() : Array
      {
         return _SafeStr_8917;
      }
      
      override protected function onSnowballPickup() : void
      {
         _SafeStr_8917 = [_SafeStr_6693 * 100];
         if(_SafeStr_6693 <= 0)
         {
            _SafeStr_6623.removeGameObject();
         }
      }
      
      public function get maxSnowballs() : int
      {
         return _maxSnowballs;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafePkg_2106 = "_-B8"
 * @identifier _SafeStr_6623 = "_-my"
 * @identifier _SafeStr_6693 = "_-42x"
 * @identifier _SafeStr_6975 = "_-D2C"
 * @identifier _SafeStr_8859 = "_-J21"
 * @identifier _SafeStr_8917 = "_-4Y"
 */
