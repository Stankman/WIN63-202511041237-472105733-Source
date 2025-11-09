package com.sulake.habbo.game.snowwar.gameobjects
{
   import _SafePkg_2106.TreeGameObjectData;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_6195;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.utils.Direction360;
   import com.sulake.habbo.game.snowwar.utils.Direction8;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   
   public class TreeGameObject extends SnowWarGameObject
   {
      
      private static const NO_BOUNDING_DATA:Array = [0];
      
      private static const BOUNDING_DATA:Array = [3200 - SnowBallGameObject.BOUNDING_DATA[0] - 1];
      
      private var _SafeStr_8859:int;
      
      private var _SafeStr_7922:Tile;
      
      private var _direction8:Direction8;
      
      private var _direction360:Direction360;
      
      private var _SafeStr_2160:int;
      
      private var _SafeStr_7825:int;
      
      private var _hits:int;
      
      public function TreeGameObject(param1:TreeGameObjectData, param2:_SafeCls_6195)
      {
         super(param1.id,false);
         isActive = true;
         _SafeStr_7922 = param2.getTileAt(Tile.convertToTileX(param1.locationX3D),Tile.convertToTileY(param1.locationY3D));
         _direction8 = Direction8.getDirection8(param1.direction);
         _direction360 = new Direction360(Direction360.direction8ToDirection360Value(_direction8));
         _SafeStr_8859 = param1.fuseObjectId;
         _SafeStr_2160 = param1.height;
         _hits = param1.hits;
         _SafeStr_7825 = param1.maxHits;
         if(_hits < _SafeStr_7825)
         {
            param2.addGameObjectToTile(this);
         }
         _SafeStr_7922.addToHeight(-_SafeStr_2160);
         _SafeStr_7922.blocked = true;
      }
      
      override public function get numberOfVariables() : int
      {
         return 9;
      }
      
      override public function getVariable(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 2;
            case 1:
               return gameObjectId;
            case 2:
               return _SafeStr_7922.location.x;
            case 3:
               return _SafeStr_7922.location.y;
            case 4:
               return _direction8.intValue();
            case 5:
               return _SafeStr_2160;
            case 6:
               return _SafeStr_8859;
            case 7:
               return _SafeStr_7825;
            case 8:
               return _hits;
            default:
               throw new Exception("No such variable:" + param1);
         }
      }
      
      override public function get boundingType() : int
      {
         return 2;
      }
      
      override public function subturn(param1:_SafeCls_6194) : void
      {
      }
      
      override public function get boundingData() : Array
      {
         if(_hits < _SafeStr_7825)
         {
            return BOUNDING_DATA;
         }
         return NO_BOUNDING_DATA;
      }
      
      override public function get location3D() : Location3D
      {
         return _SafeStr_7922.location;
      }
      
      override public function get direction360() : Direction360
      {
         return _direction360;
      }
      
      override public function onSnowBallHit(param1:_SafeCls_6195, param2:SnowBallGameObject) : void
      {
         if(_hits < _SafeStr_7825)
         {
            _hits = _hits + 1;
         }
         if(_hits >= _SafeStr_7825)
         {
            _SafeStr_7922.removeGameObject();
         }
      }
      
      public function get maxHits() : int
      {
         return _SafeStr_7825;
      }
      
      public function get hits() : int
      {
         return _hits;
      }
      
      public function get fuseObjectId() : int
      {
         return _SafeStr_8859;
      }
      
      override public function get collisionHeight() : int
      {
         return _SafeStr_2160;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafePkg_2106 = "_-B8"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_7825 = "_-hU"
 * @identifier _SafeStr_7922 = "_-923"
 * @identifier _SafeStr_8859 = "_-J21"
 */
