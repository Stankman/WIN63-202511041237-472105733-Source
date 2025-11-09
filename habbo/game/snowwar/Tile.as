package com.sulake.habbo.game.snowwar
{
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.FuseObjectData;
   import com.sulake.habbo.game.snowwar.arena.IGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowWarGameObject;
   import com.sulake.habbo.game.snowwar.utils.Direction8;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_6393;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_6222;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_6223;
   
   public class Tile extends _SafeCls_6223
   {
      
      public static const TILE_WIDTH:int = 3200;
      
      public static const TILE_HALFWIDTH:int = _SafeCls_6393.javaDiv(3200 / 2);
      
      public static const TILE_ONEANDHALFWIDTH:int = 3200 + TILE_HALFWIDTH;
      
      public static const TILE_DIAMETER:int = int(Math.sqrt(20480000));
      
      private var _SafeStr_2734:Location3D;
      
      private var _SafeStr_8102:Array;
      
      private var _gameObject:SnowWarGameObject;
      
      private var _SafeStr_8705:Array;
      
      private var _SafeStr_2878:Array;
      
      private var _SafeStr_8880:Boolean;
      
      private var _SafeStr_2160:int;
      
      public function Tile(param1:int, param2:int)
      {
         super();
         _SafeStr_8102 = [];
         _SafeStr_8705 = [param1,param2,0];
         _SafeStr_2734 = new Location3D(param1 * 3200,param2 * 3200,0);
         _SafeStr_2878 = [];
      }
      
      public static function convertToTileX(param1:int) : int
      {
         return _SafeCls_6393.javaDiv((param1 + Tile.TILE_HALFWIDTH) / 3200);
      }
      
      public static function convertToTileY(param1:int) : int
      {
         return _SafeCls_6393.javaDiv((param1 + Tile.TILE_HALFWIDTH) / 3200);
      }
      
      public static function convertFromTileX(param1:int) : int
      {
         return param1 * 3200;
      }
      
      public static function convertFromTileY(param1:int) : int
      {
         return param1 * 3200;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_2734 != null)
         {
            _SafeStr_2734.dispose();
            _SafeStr_2734 = null;
         }
         _SafeStr_8102 = [];
         _gameObject = null;
         _SafeStr_8705 = [];
         _SafeStr_2878 = [];
         _SafeStr_8880 = false;
      }
      
      public function get fuseObjects() : Array
      {
         return _SafeStr_2878;
      }
      
      public function addFuseObject(param1:FuseObjectData) : void
      {
         fuseObjects.push(param1);
         addToHeight(param1.height);
      }
      
      public function addToHeight(param1:int) : void
      {
         _SafeStr_2160 += param1;
         if(_SafeStr_2160 < 0)
         {
            _SafeStr_2160 = 0;
         }
      }
      
      public function get fuseLocation() : Array
      {
         return _SafeStr_8705;
      }
      
      public function get location() : Location3D
      {
         return _SafeStr_2734;
      }
      
      public function locationIsInTileRange(param1:Location3D) : Boolean
      {
         var _loc2_:int = _SafeStr_2734.x - param1.x;
         if(_loc2_ < 0)
         {
            _loc2_ = -_loc2_;
         }
         var _loc3_:int = _SafeStr_2734.y - param1.y;
         if(_loc3_ < 0)
         {
            _loc3_ = -_loc3_;
         }
         return _loc2_ < TILE_HALFWIDTH && _loc3_ < TILE_HALFWIDTH;
      }
      
      public function linkTile(param1:Tile, param2:Direction8) : void
      {
         createLinkToTile(param1,param2);
         param1.createLinkToTile(this,param2.oppositeDirection());
      }
      
      private function createLinkToTile(param1:Tile, param2:Direction8) : void
      {
         _SafeStr_8102[param2.intValue()] = param1;
      }
      
      public function getTileInDirection(param1:Direction8) : Tile
      {
         return _SafeStr_8102[param1.intValue()];
      }
      
      public function canMoveTo(param1:IGameObject) : Boolean
      {
         var _loc2_:Boolean = false;
         if(param1)
         {
            _loc2_ = occupyingHuman != null && param1.isGhost && occupyingHuman.ghostObjectId == param1.gameObjectId;
         }
         var _loc3_:* = false;
         if(fuseObjects.length == 1)
         {
            _loc3_ = !(fuseObjects[0] as FuseObjectData).canStandOn;
         }
         else if(fuseObjects.length > 1)
         {
            _loc3_ = true;
         }
         return !_loc3_ && (_gameObject == null || _loc2_) && !_SafeStr_8880;
      }
      
      public function addGameObject(param1:SnowWarGameObject) : Boolean
      {
         if(!_gameObject)
         {
            _gameObject = param1;
            var _loc2_:Boolean = true;
         }
         return false;
      }
      
      public function removeGameObject() : SnowWarGameObject
      {
         var _loc1_:SnowWarGameObject = null;
         if(_gameObject)
         {
            _loc1_ = _gameObject;
            _gameObject = null;
         }
         return _loc1_;
      }
      
      public function get gameObject() : SnowWarGameObject
      {
         return _gameObject;
      }
      
      public function get occupyingHuman() : HumanGameObject
      {
         if(_gameObject && _gameObject is HumanGameObject)
         {
            return gameObject as HumanGameObject;
         }
         return null;
      }
      
      public function removeOccupyingHuman() : HumanGameObject
      {
         var _loc1_:HumanGameObject = occupyingHuman;
         if(_loc1_)
         {
            _gameObject = null;
         }
         return _loc1_;
      }
      
      override public function distanceTo(param1:_SafeCls_6222) : int
      {
         var _loc2_:Tile = param1 as Tile;
         return _SafeStr_2734.distanceTo(_loc2_.location);
      }
      
      override public function directionTo(param1:_SafeCls_6222) : Direction8
      {
         var _loc2_:Tile = param1 as Tile;
         return _SafeStr_2734.directionTo(_loc2_.location);
      }
      
      override public function getNodeAt(param1:Direction8) : _SafeCls_6222
      {
         return _SafeStr_8102[param1.intValue()];
      }
      
      override public function directionIsBlocked(param1:Direction8, param2:IGameObject) : Boolean
      {
         return canMoveTo(param2);
      }
      
      override public function getPathCost(param1:Direction8, param2:IGameObject) : int
      {
         if(param1.isDiagonal())
         {
            return 3200;
         }
         return TILE_DIAMETER;
      }
      
      public function get height() : int
      {
         return _SafeStr_2160;
      }
      
      public function toString() : String
      {
         return " X:" + _SafeStr_2734.x + " Y:" + _SafeStr_2734.y + " Z:" + _SafeStr_2734.z;
      }
      
      public function set blocked(param1:Boolean) : void
      {
         _SafeStr_8880 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6222 = "_-62z"
 * @identifier _SafeCls_6223 = "_-82U"
 * @identifier _SafeCls_6393 = "_-61O"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_2734 = "_-11y"
 * @identifier _SafeStr_2878 = "_-IK"
 * @identifier _SafeStr_8102 = "_-jz"
 * @identifier _SafeStr_8705 = "_-OG"
 * @identifier _SafeStr_8880 = "_-Ce"
 */
