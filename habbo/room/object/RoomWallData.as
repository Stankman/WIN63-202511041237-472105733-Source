package com.sulake.habbo.room.object
{
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import flash.geom.Point;
   
   public class RoomWallData
   {
      
      public static var WALL_DIRECTION_VECTORS:Array = [];
      
      public static var WALL_NORMAL_VECTORS:Array = [];
      
      WALL_DIRECTION_VECTORS.push(new Vector3d(1,0,0));
      WALL_DIRECTION_VECTORS.push(new Vector3d(0,1,0));
      WALL_DIRECTION_VECTORS.push(new Vector3d(-1,0,0));
      WALL_DIRECTION_VECTORS.push(new Vector3d(0,-1,0));
      WALL_NORMAL_VECTORS.push(new Vector3d(0,1,0));
      WALL_NORMAL_VECTORS.push(new Vector3d(-1,0,0));
      WALL_NORMAL_VECTORS.push(new Vector3d(0,-1,0));
      WALL_NORMAL_VECTORS.push(new Vector3d(1,0,0));
      
      private var _corners:Array = [];
      
      private var _SafeStr_2345:Array = [];
      
      private var _directions:Array = [];
      
      private var _SafeStr_2219:Array = [];
      
      private var _SafeStr_2573:Array = [];
      
      private var _borders:Array = [];
      
      private var _hideWalls:Array = [];
      
      private var _SafeStr_2750:Array = [];
      
      private var _SafeStr_2670:Array = [];
      
      private var _SafeStr_3812:Boolean = false;
      
      private var _count:int = 0;
      
      public function RoomWallData()
      {
         super();
      }
      
      public function addWall(param1:Point, param2:int, param3:int, param4:Boolean, param5:Boolean) : void
      {
         if(_SafeStr_3812 || checkIsNotDuplicate(param1,param2,param3,param4,param5))
         {
            _corners.push(param1);
            _directions.push(param2);
            _SafeStr_2219.push(param3);
            _borders.push(param4);
            _SafeStr_2573.push(param5);
            _hideWalls.push(false);
            _SafeStr_2750.push(false);
            _SafeStr_2670.push(false);
            _count = _count + 1;
         }
      }
      
      private function checkIsNotDuplicate(param1:Point, param2:int, param3:int, param4:Boolean, param5:Boolean) : Boolean
      {
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _count)
         {
            if(_corners[_loc6_].x == param1.x && _corners[_loc6_].y == param1.y && _directions[_loc6_] == param2 && _SafeStr_2219[_loc6_] == param3 && _borders[_loc6_] == param4 && _SafeStr_2573[_loc6_] == param5)
            {
               return false;
            }
            _loc6_++;
         }
         return true;
      }
      
      public function get count() : int
      {
         return _count;
      }
      
      public function getCorner(param1:int) : Point
      {
         return _corners[param1];
      }
      
      public function getEndPoint(param1:int) : Point
      {
         calculateWallEndPoints();
         return _SafeStr_2345[param1];
      }
      
      public function getLength(param1:int) : int
      {
         return _SafeStr_2219[param1];
      }
      
      public function getDirection(param1:int) : int
      {
         return _directions[param1];
      }
      
      public function getBorder(param1:int) : Boolean
      {
         return _borders[param1];
      }
      
      public function getHideWall(param1:int) : Boolean
      {
         return _hideWalls[param1];
      }
      
      public function getLeftTurn(param1:int) : Boolean
      {
         return _SafeStr_2573[param1];
      }
      
      public function getManuallyLeftCut(param1:int) : Boolean
      {
         return _SafeStr_2750[param1];
      }
      
      public function getManuallyRightCut(param1:int) : Boolean
      {
         return _SafeStr_2670[param1];
      }
      
      public function setHideWall(param1:int, param2:Boolean) : void
      {
         _hideWalls[param1] = param2;
      }
      
      public function setLength(param1:int, param2:int) : void
      {
         if(param2 < _SafeStr_2219[param1])
         {
            _SafeStr_2219[param1] = param2;
            _SafeStr_2670[param1] = true;
         }
      }
      
      public function moveCorner(param1:int, param2:int) : void
      {
         var _loc3_:IVector3d = null;
         if(param2 > 0 && param2 < _SafeStr_2219[param1])
         {
            _loc3_ = WALL_DIRECTION_VECTORS[getDirection(param1)];
            _corners[param1] = _corners[param1].add(new Point(param2 * _loc3_.x,param2 * _loc3_.y));
            _SafeStr_2219[param1] -= param2;
            _SafeStr_2750[param1] = true;
         }
      }
      
      private function calculateWallEndPoints() : void
      {
         if(_SafeStr_2345.length != count)
         {
            _SafeStr_2345 = [];
            var _loc5_:int = 0;
            while(0 < count)
            {
               var _loc3_:Point = getCorner(0);
               var _loc1_:Point = new Point(null.x,null.y);
               var _loc2_:IVector3d = RoomWallData.WALL_DIRECTION_VECTORS[getDirection(0)];
               var _loc4_:int = getLength(0);
               null.x += null.x * 0;
               null.y += null.y * 0;
               _SafeStr_2345.push(null);
               _loc5_++;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2219 = "_-G14"
 * @identifier _SafeStr_2345 = "_-61u"
 * @identifier _SafeStr_2573 = "_-SF"
 * @identifier _SafeStr_2670 = "_-y1F"
 * @identifier _SafeStr_2750 = "_-o1V"
 * @identifier _SafeStr_3812 = "_-32Y"
 */
