package com.sulake.habbo.game.snowwar.gameobjects
{
   import _SafePkg_2106.HumanGameObjectData;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.Tile;
   import com.sulake.habbo.game.snowwar._SafeCls_6245;
   import com.sulake.habbo.game.snowwar._SafeCls_6195;
   import com.sulake.habbo.game.snowwar.arena.SynchronizedGameArena;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.utils.Direction360;
   import com.sulake.habbo.game.snowwar.utils.Direction8;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   import com.sulake.habbo.game.snowwar.utils._SafeCls_6393;
   
   public class HumanGameObject extends SnowWarGameObject
   {
      
      public static const _SafeStr_10945:int = 534;
      
      public static const INITIAL_SNOWBALL_COUNT:int = 5;
      
      public static const MAXIMUM_SNOWBALL_COUNT:int = 5;
      
      public static const INITIAL_HIT_POINTS:int = 5;
      
      public static const SNOWBALL_CREATE_TIME:int = 20;
      
      public static const STUN_TIME:int = 100;
      
      public static const INVINCIBLE_AFTER_STUN_TIME:int = 60;
      
      public static const ACTIVITY_STATE_NORMAL:int = 0;
      
      public static const ACTIVITY_STATE_MAKING_SNOWBALL:int = 1;
      
      public static const ACTIVITY_STATE_STUNNED:int = 2;
      
      public static const ACTIVITY_STATE_INVINCIBLE_AFTER_STUN:int = 3;
      
      public static const SNOWBALL_THROW_INTERVAL:int = 5;
      
      public static const PLAYER_HEIGHT:int = 5000;
      
      private static const SCORE_ON_KNOCK_DOWN:int = 5;
      
      private static const SCORE_ON_HIT:int = 1;
      
      public static const BOUNDING_DATA:Array = [1600];
      
      private var _SafeStr_6623:Tile;
      
      private var _SafeStr_6565:Tile;
      
      private var _SafeStr_3630:Boolean;
      
      private var _SafeStr_6636:Location3D = new Location3D(0,0,0);
      
      private var _SafeStr_6762:Location3D = new Location3D(0,0,0);
      
      private var _SafeStr_3070:Direction8 = Direction8.SE;
      
      private var _hitPoints:int;
      
      private var _SafeStr_6693:int;
      
      protected var _SafeStr_9219:int;
      
      private var _SafeStr_6758:int;
      
      private var _SafeStr_6601:int;
      
      private var _SafeStr_2618:int;
      
      private var _SafeStr_7426:int;
      
      private var _SafeStr_7537:int;
      
      private var _name:String;
      
      private var _SafeStr_3107:String;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2257:String;
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_9761:int = 0;
      
      private var _SafeStr_6568:SnowWarEngine;
      
      private var _SafeStr_8077:_SafeCls_58;
      
      public function HumanGameObject(param1:_SafeCls_6195, param2:HumanGameObjectData, param3:Boolean, param4:SnowWarEngine)
      {
         super(param2.id,param3);
         _SafeStr_2257 = param2.sex;
         _name = param2.name;
         _SafeStr_3107 = param2.mission;
         _SafeStr_2519 = param2.figure;
         _SafeStr_7426 = param2.team;
         _SafeStr_2533 = param2.userId;
         _SafeStr_6601 = param2.activityState;
         _SafeStr_6758 = param2.activityTimer;
         _SafeStr_6636.change2DLocation(param2.currentLocationX,param2.currentLocationY);
         _SafeStr_3070 = Direction8.getDirection8(param2.bodyDirection);
         _hitPoints = param2.hitPoints;
         _SafeStr_6762.change2DLocation(param2.moveTargetX,param2.moveTargetY);
         _SafeStr_6693 = param2.snowBallCount;
         _SafeStr_2618 = param2.score;
         _SafeStr_6623 = param1.getTileAt(param2.currentTileX,param2.currentTileY);
         _SafeStr_6623.addGameObject(this);
         var _loc5_:Tile = param1.getTileAt(param2.nextTileX,param2.nextTileY);
         if(_loc5_ != _SafeStr_6623)
         {
            _SafeStr_6565 = _loc5_;
            _SafeStr_6565.addGameObject(this);
            _SafeStr_6623.removeOccupyingHuman();
            _SafeStr_3630 = true;
         }
         _SafeStr_6568 = param4;
         _SafeStr_8077 = new _SafeCls_58();
      }
      
      public function get visualizationMode() : int
      {
         return _SafeStr_9761;
      }
      
      public function set visualizationMode(param1:int) : void
      {
         _SafeStr_9761 = param1;
      }
      
      public function get invincible() : Boolean
      {
         return _SafeStr_6601 == 3;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_2257 = "";
         _name = "";
         _SafeStr_3107 = "";
         _SafeStr_2519 = "";
         _SafeStr_7426 = 0;
         _SafeStr_2533 = 0;
         _SafeStr_6636 = null;
         _SafeStr_3070 = null;
         _SafeStr_6762 = null;
         _SafeStr_6693 = 0;
         _SafeStr_2618 = 0;
         _SafeStr_3630 = false;
         _SafeStr_6568 = null;
         _SafeStr_8077 = null;
      }
      
      override public function get numberOfVariables() : int
      {
         return 19;
      }
      
      override public function getVariable(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 5;
            case 1:
               return _SafeStr_6975;
            case 2:
               return _SafeStr_6636.x;
            case 3:
               return _SafeStr_6636.y;
            case 4:
               return _SafeStr_6623.fuseLocation[0];
            case 5:
               return _SafeStr_6623.fuseLocation[1];
            case 6:
               return _SafeStr_3070.intValue();
            case 7:
               return _hitPoints;
            case 8:
               return _SafeStr_6693;
            case 9:
               return _SafeStr_9219;
            case 10:
               return _SafeStr_6758;
            case 11:
               return _SafeStr_6601;
            case 12:
               return _SafeStr_6565 != null ? _SafeStr_6565.fuseLocation[0] : _SafeStr_6623.fuseLocation[0];
            case 13:
               return _SafeStr_6565 != null ? _SafeStr_6565.fuseLocation[1] : _SafeStr_6623.fuseLocation[1];
            case 14:
               return _SafeStr_6762.x;
            case 15:
               return _SafeStr_6762.y;
            case 16:
               return _SafeStr_2618;
            case 17:
               return _SafeStr_7426;
            case 18:
               return _SafeStr_2533;
            default:
               throw new Exception("No such variable:" + param1);
         }
      }
      
      public function reinitGhost(param1:HumanGameObject) : void
      {
         _SafeStr_6636.change2DLocation(param1._SafeStr_6636.x,param1._SafeStr_6636.y);
         _SafeStr_6623 = param1._SafeStr_6623;
         _SafeStr_3070 = param1._SafeStr_3070;
         _hitPoints = param1._hitPoints;
         _SafeStr_6693 = param1._SafeStr_6693;
         _SafeStr_9219 = param1._SafeStr_9219;
         _SafeStr_6758 = param1._SafeStr_6758;
         _SafeStr_6601 = param1._SafeStr_6601;
         _SafeStr_6565 = param1._SafeStr_6565;
         _SafeStr_6762.change2DLocation(param1._SafeStr_6762.x,param1._SafeStr_6762.y);
         _SafeStr_2618 = param1._SafeStr_2618;
         _SafeStr_7426 = param1._SafeStr_7426;
         _SafeStr_2533 = param1._SafeStr_2533;
      }
      
      public function isInGhostDistance(param1:int, param2:Location3D) : Boolean
      {
         var _loc3_:Location3D = _SafeStr_8077[param1];
         if(_loc3_)
         {
            return _loc3_.isInDistance(param2,Tile.TILE_ONEANDHALFWIDTH);
         }
         return false;
      }
      
      public function addGhostLocation(param1:int) : void
      {
         var _loc2_:Location3D = new Location3D(0,0,0);
         _loc2_.change2DLocation(_SafeStr_6636.x,_SafeStr_6636.y);
         _SafeStr_8077[param1] = _loc2_;
      }
      
      public function removeGhostLocation(param1:int) : void
      {
         _SafeStr_8077.remove(param1);
      }
      
      public function setBodyDirection(param1:Direction8) : void
      {
         _SafeStr_3070 = param1;
      }
      
      override public function get boundingType() : int
      {
         return 2;
      }
      
      override public function get boundingData() : Array
      {
         return BOUNDING_DATA;
      }
      
      override public function get location3D() : Location3D
      {
         return _SafeStr_6636;
      }
      
      override public function get direction360() : Direction360
      {
         return null;
      }
      
      override public function onRemove() : void
      {
         if(_SafeStr_6623 && _SafeStr_6623.occupyingHuman == this)
         {
            _SafeStr_6623.removeOccupyingHuman();
         }
         if(_SafeStr_6565 && _SafeStr_6565.occupyingHuman == this)
         {
            _SafeStr_6565.removeOccupyingHuman();
         }
         _SafeStr_3630 = false;
      }
      
      public function activityTimerTriggered() : void
      {
         if(_SafeStr_6601 == 2)
         {
            _hitPoints = 5;
            _SafeStr_6601 = 3;
            _SafeStr_6758 = 60;
            return;
         }
         if(_SafeStr_6601 == 1)
         {
            _SafeStr_6693 = _SafeStr_6693 + 1;
         }
         _SafeStr_6601 = 0;
         _SafeStr_6568.stopWaitingForSnowball(gameObjectId);
      }
      
      override public function subturn(param1:_SafeCls_6194) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Direction8 = null;
         var _loc4_:_SafeCls_6195 = param1 as _SafeCls_6195;
         if(_SafeStr_6758 > 0)
         {
            if(_SafeStr_6758 == 1)
            {
               activityTimerTriggered();
            }
            _SafeStr_6758 = _SafeStr_6758 - 1;
         }
         if(_SafeStr_7537 > 0)
         {
            _SafeStr_7537 = _SafeStr_7537 - 1;
         }
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log(gameObjectId + " currentTile:" + _SafeStr_6623 + " nextTile:" + _SafeStr_6565);
         }
         if(canMove() && _SafeStr_6623 != null)
         {
            if(_SafeStr_6565 != null)
            {
               if(HabboGamesCom.logEnabled)
               {
                  HabboGamesCom.log(gameObjectId + " Moving towards next tile:" + _SafeStr_6565 + " _currentLocation:" + _SafeStr_6636);
               }
               moveTowardsNextTile();
            }
            else if(!_SafeStr_6623.locationIsInTileRange(_SafeStr_6762))
            {
               _loc2_ = Direction360.getAngleFromComponents(_SafeStr_6762.x - _SafeStr_6623.location.x,_SafeStr_6762.y - _SafeStr_6623.location.y);
               _loc3_ = Direction360.direction360ValueToDirection8(_loc2_);
               _SafeStr_6565 = _SafeStr_6623.getTileInDirection(_loc3_);
               if(_SafeStr_6565 == null || !_SafeStr_6565.canMoveTo(this))
               {
                  if(_SafeStr_6565 != null && !_SafeStr_6565.canMoveTo(this))
                  {
                     if(_SafeStr_6762.equals(_SafeStr_6565.location))
                     {
                        _SafeStr_6565 = null;
                        stopMovement();
                        return;
                     }
                  }
                  _loc3_ = _loc3_.rotateDirection(-1);
                  _SafeStr_6565 = _SafeStr_6623.getTileInDirection(_loc3_);
                  if(_SafeStr_6565 == null || !_SafeStr_6565.canMoveTo(this))
                  {
                     _loc3_ = _loc3_.rotateDirection(2);
                     _SafeStr_6565 = _SafeStr_6623.getTileInDirection(_loc3_);
                     if(_SafeStr_6565 != null && !_SafeStr_6565.canMoveTo(this))
                     {
                        _SafeStr_6565 = null;
                     }
                  }
               }
               if(_SafeStr_6565 != null)
               {
                  if(!isGhost)
                  {
                     _SafeStr_6623.removeOccupyingHuman();
                     _SafeStr_6565.addGameObject(this);
                  }
                  setBodyDirection(_loc3_);
                  moveTowardsNextTile();
               }
               else
               {
                  _SafeStr_3630 = false;
               }
               if(HabboGamesCom.logEnabled)
               {
                  HabboGamesCom.log(gameObjectId + " Starting to move to next tile in direction360:" + _loc2_ + ", nextTile is now " + _SafeStr_6565 + "_currentLocationn:" + _SafeStr_6636 + ", moveTarget:" + _SafeStr_6762);
               }
            }
            else
            {
               _SafeStr_3630 = false;
            }
         }
         else
         {
            _SafeStr_3630 = false;
         }
      }
      
      private function moveTowardsNextTile() : void
      {
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log(gameObjectId + " [MoveTowardsNextTile], currentX: " + _SafeStr_6636.x + " currentY: " + _SafeStr_6636.y);
         }
         var _loc5_:int = _SafeStr_6565.location.x;
         var _loc1_:* = _SafeStr_6636.x;
         var _loc2_:int = _loc1_ - _loc5_;
         if(_loc2_ != 0)
         {
            if(_loc2_ < 0)
            {
               if(_loc2_ > -534)
               {
                  _loc1_ = _loc5_;
               }
               else
               {
                  _loc1_ += 534;
               }
            }
            else if(_loc2_ < 534)
            {
               _loc1_ = _loc5_;
            }
            else
            {
               _loc1_ -= 534;
            }
         }
         var _loc3_:int = _SafeStr_6565.location.y;
         var _loc6_:* = _SafeStr_6636.y;
         var _loc4_:int = _loc6_ - _loc3_;
         if(_loc4_ != 0)
         {
            if(_loc4_ < 0)
            {
               if(_loc4_ > -534)
               {
                  _loc6_ = _loc3_;
               }
               else
               {
                  _loc6_ += 534;
               }
            }
            else if(_loc4_ < 534)
            {
               _loc6_ = _loc3_;
            }
            else
            {
               _loc6_ -= 534;
            }
         }
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log(gameObjectId + " [MoveTowardsNextTile], nextX: " + _loc1_ + " nextY: " + _loc6_);
         }
         _SafeStr_6636.change2DLocation(_loc1_,_loc6_);
         if(_SafeStr_6636.distanceTo(_SafeStr_6565.location) < _SafeCls_6393.javaDiv(534 / 2))
         {
            _SafeStr_6623 = _SafeStr_6565;
            _SafeStr_6565 = null;
         }
         _SafeStr_3630 = true;
      }
      
      public function changeMoveTarget(param1:int, param2:int) : void
      {
         if(_SafeStr_6601 == 1)
         {
            _SafeStr_6601 = 0;
            _SafeStr_6758 = 0;
            _SafeStr_6568.stopWaitingForSnowball(gameObjectId);
         }
         if(_SafeStr_6601 == 0 || _SafeStr_6601 == 3)
         {
            _SafeStr_6762.change2DLocation(param1,param2);
         }
      }
      
      public function get currentLocation() : Location3D
      {
         return _SafeStr_6636;
      }
      
      public function playerIsHitBySnowball(param1:_SafeCls_6195, param2:HumanGameObject, param3:int) : void
      {
         if(_SafeStr_8781)
         {
            return;
         }
         if(_SafeStr_7426 == param2.team)
         {
            return;
         }
         if(_hitPoints > 0)
         {
            if(_hitPoints == 1)
            {
               playerFallsDown(param3);
               param2.onKnockDownHuman(param1,this);
               SnowWarEngine.playSound("HBSTG_snowwar_hit3");
            }
            _hitPoints = _hitPoints - 1;
            _SafeStr_6568.registerHit(this,param2);
         }
      }
      
      public function onHitHuman(param1:_SafeCls_6195, param2:HumanGameObject) : void
      {
         if(!param2.isGhost && (team != param2.team || Boolean(_SafeCls_6245(param1.gameArena.getExtension()).isDeathMatch())))
         {
            addScore(param1.gameArena,1);
         }
      }
      
      public function onKnockDownHuman(param1:_SafeCls_6195, param2:HumanGameObject) : void
      {
         if(!param2.isGhost && (team != param2.team || Boolean(_SafeCls_6245(param1.gameArena.getExtension()).isDeathMatch())))
         {
            addScore(param1.gameArena,5);
         }
      }
      
      public function addScore(param1:SynchronizedGameArena, param2:int) : void
      {
         _SafeStr_2618 += param2;
         param1.addTeamScore(team,param2);
      }
      
      public function playerFallsDown(param1:int) : void
      {
         _SafeStr_6601 = 2;
         _SafeStr_6758 = 100;
         setBodyDirection(Direction360.direction360ValueToDirection8(param1).oppositeDirection());
         stopMovement();
         _SafeStr_6568.stopWaitingForSnowball(gameObjectId);
      }
      
      public function stopMovement() : void
      {
         if(_SafeStr_6565 == null)
         {
            _SafeStr_6762.changeLocationToLocation(_SafeStr_6623.location);
            _SafeStr_6636.changeLocationToLocation(_SafeStr_6623.location);
         }
         else
         {
            _SafeStr_6623 = _SafeStr_6565;
            _SafeStr_6636.changeLocationToLocation(_SafeStr_6565.location);
            _SafeStr_6762.changeLocationToLocation(_SafeStr_6565.location);
            _SafeStr_6565 = null;
         }
         _SafeStr_3630 = false;
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log("Stopped. dir:" + _SafeStr_3070 + "_currentTilee:" + _SafeStr_6623 + "_nextTilee:" + _SafeStr_6565 + "_currentLocationn:" + _SafeStr_6636 + "_moveTargett:" + _SafeStr_6762);
         }
      }
      
      public function getBodyDirection() : int
      {
         return _SafeStr_3070.intValue();
      }
      
      public function canThrowSnowballs() : Boolean
      {
         return _SafeStr_6693 > 0 && _SafeStr_7537 < 1 && (_SafeStr_6601 == 0 || _SafeStr_6601 == 3);
      }
      
      public function startThrowTimer() : void
      {
         _SafeStr_7537 = 5;
      }
      
      public function throwSnowball(param1:int, param2:int) : Boolean
      {
         if(_SafeStr_6693 < 1)
         {
            return false;
         }
         stopMovement();
         var _loc4_:int = Direction360.getAngleFromComponents(param1 - _SafeStr_6636.x,param2 - _SafeStr_6636.y);
         var _loc3_:int = Direction360.direction360ValueToDirection8(_loc4_).intValue();
         setBodyDirection(Direction8.getDirection8(_loc3_));
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log("Turning to:" + _loc3_ + " 360 value:" + _loc4_ + " target:" + param1 + "," + param2 + " location:" + _SafeStr_6636.x + "," + _SafeStr_6636.y);
         }
         _SafeStr_6693 = _SafeStr_6693 - 1;
         return true;
      }
      
      public function canMove() : Boolean
      {
         return _SafeStr_6601 == 0 || _SafeStr_6601 == 3;
      }
      
      public function canMakeSnowballs() : Boolean
      {
         return (_SafeStr_6601 == 0 || _SafeStr_6601 == 3) && (_SafeStr_6693 < 5 || isGhost);
      }
      
      public function startMakingSnowball() : void
      {
         if(canMakeSnowballs())
         {
            _SafeStr_6601 = 1;
            _SafeStr_6758 = 20;
            stopMovement();
         }
      }
      
      public function getRemainingSnowballCapacity() : int
      {
         return 5 - _SafeStr_6693;
      }
      
      public function addSnowballs(param1:int) : void
      {
         _SafeStr_6693 += param1;
      }
      
      public function isStunned() : Boolean
      {
         return _SafeStr_6601 == 2;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get mission() : String
      {
         return _SafeStr_3107;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get sex() : String
      {
         return _SafeStr_2257;
      }
      
      public function get score() : int
      {
         return _SafeStr_2618;
      }
      
      public function get team() : int
      {
         return _SafeStr_7426;
      }
      
      public function get snowballs() : int
      {
         return _SafeStr_6693;
      }
      
      public function get hitPoints() : int
      {
         return _hitPoints;
      }
      
      public function get posture() : String
      {
         if(_SafeStr_7537 > 0)
         {
            return "swthrow";
         }
         switch(_SafeStr_6601 - 1)
         {
            case 0:
               return "swpick";
            case 1:
               return "swdieback";
            default:
               if(_SafeStr_3630)
               {
                  return "swrun";
               }
               return "std";
         }
      }
      
      public function get action() : String
      {
         switch(_SafeStr_6601 - 3)
         {
            case 0:
               return "figure_dance";
            default:
               return "figure_dance";
         }
      }
      
      public function get parameter() : int
      {
         if(_SafeStr_7537 > 1)
         {
            return 1;
         }
         if(_SafeStr_7537 == 1)
         {
            return 0;
         }
         switch(_SafeStr_6601 - 3)
         {
            case 0:
               return 1;
            default:
               return 0;
         }
      }
      
      override public function testSnowBallCollision(param1:SnowBallGameObject) : Boolean
      {
         if(!_SafeStr_8781 && _SafeStr_6601 != 2 && _SafeStr_6601 != 3 && param1.throwingHuman != this && super.testSnowBallCollision(param1))
         {
            return true;
         }
         return false;
      }
      
      override public function onSnowBallHit(param1:_SafeCls_6195, param2:SnowBallGameObject) : void
      {
         var _loc3_:HumanGameObject = param2.throwingHuman;
         playerIsHitBySnowball(param1,_loc3_,param2.direction360.intValue());
         _loc3_.onHitHuman(param1,this);
         SnowWarEngine.playSound("HBSTG_snowwar_hit1");
      }
      
      override public function get collisionHeight() : int
      {
         return 5000;
      }
      
      public function toString() : String
      {
         return " ref:" + _SafeStr_6975 + "_name:" + _name;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafeCls_6245 = "_-Y11"
 * @identifier _SafeCls_6393 = "_-61O"
 * @identifier _SafePkg_2106 = "_-B8"
 * @identifier _SafeStr_2257 = "_-I1W"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2618 = "_-G1Y"
 * @identifier _SafeStr_3070 = "_-i13"
 * @identifier _SafeStr_3107 = "_-ey"
 * @identifier _SafeStr_3630 = "_-A12"
 * @identifier _SafeStr_6565 = "_-L2S"
 * @identifier _SafeStr_6568 = "_-Yr"
 * @identifier _SafeStr_6601 = "_-c1O"
 * @identifier _SafeStr_6623 = "_-my"
 * @identifier _SafeStr_6636 = "_-Ma"
 * @identifier _SafeStr_6693 = "_-42x"
 * @identifier _SafeStr_6758 = "_-1P"
 * @identifier _SafeStr_6762 = "_-21E"
 * @identifier _SafeStr_6975 = "_-D2C"
 * @identifier _SafeStr_7426 = "_-PQ"
 * @identifier _SafeStr_7537 = "_-Kw"
 * @identifier _SafeStr_8077 = "_-l1X"
 * @identifier _SafeStr_8781 = "_-72Q"
 * @identifier _SafeStr_9219 = "_-J2E"
 * @identifier _SafeStr_9761 = "_-sI"
 * @identifier _SafeStr_10945 = "_-82s"
 */
