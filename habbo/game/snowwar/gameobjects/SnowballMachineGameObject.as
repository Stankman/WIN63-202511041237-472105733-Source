package com.sulake.habbo.game.snowwar.gameobjects
{
   import _SafePkg_2106.SnowballMachineGameObjectData;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_6195;
   import com.sulake.habbo.game.snowwar.utils.Direction8;
   
   public class SnowballMachineGameObject extends SnowballGivingGameObject
   {
      
      public static var BOUNDING_DATA:Array = [1200];
      
      private var _maxSnowballs:int;
      
      private var _SafeStr_9010:Direction8;
      
      public function SnowballMachineGameObject(param1:SnowballMachineGameObjectData, param2:_SafeCls_6195)
      {
         super(param1.id,param1.snowballCount,param2.getTileAt(Tile.convertToTileX(param1.locationX3D),Tile.convertToTileY(param1.locationY3D)),param1.fuseObjectId);
         _maxSnowballs = param1.maxSnowballs;
         _SafeStr_9010 = Direction8.getDirection8(param1.direction);
         param2.addGameObjectToTile(this);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_9010 = null;
      }
      
      override public function get numberOfVariables() : int
      {
         return 8;
      }
      
      override public function getVariable(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 4;
            case 1:
               return _SafeStr_6975;
            case 2:
               return _SafeStr_6623.location.x;
            case 3:
               return _SafeStr_6623.location.y;
            case 4:
               return _SafeStr_9010.intValue();
            case 5:
               return _maxSnowballs;
            case 6:
               return _SafeStr_6693;
            case 7:
               return _SafeStr_8859;
            default:
               throw new Exception("No such variable:" + param1);
         }
      }
      
      override public function get boundingData() : Array
      {
         return BOUNDING_DATA;
      }
      
      public function createSnowball() : void
      {
         if(_SafeStr_6693 < _maxSnowballs)
         {
            _SafeStr_6693 = _SafeStr_6693 + 1;
         }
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
 * @identifier _SafeStr_9010 = "_-e1H"
 */
