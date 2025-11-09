package com.sulake.habbo.room.object.logic
{
   import com.sulake.habbo.room.events.RoomObjectMoveEvent;
   import com.sulake.habbo.room.messages.RoomObjectMoveUpdateMessage;
   import com.sulake.room.events.RoomObjectEvent;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.object.IRoomObjectModelController;
   import com.sulake.room.object.logic.ObjectLogicBase;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class MovingObjectLogic extends ObjectLogicBase
   {
      
      public static const DEFAULT_UPDATE_INTERVAL:int = 500;
      
      private static var helper_vector:Vector3d = new Vector3d();
      
      private var _SafeStr_6945:Vector3d = new Vector3d();
      
      private var _SafeStr_2800:Vector3d = new Vector3d();
      
      private var _liftAmount:Number = 0;
      
      private var _lastUpdateTime:int = 0;
      
      private var _changeTime:int;
      
      private var _SafeStr_8024:int = 500;
      
      public function MovingObjectLogic()
      {
         super();
      }
      
      protected function get lastUpdateTime() : int
      {
         return _lastUpdateTime;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_2800 = null;
         _SafeStr_6945 = null;
      }
      
      override public function set object(param1:IRoomObjectController) : void
      {
         super.object = param1;
         if(param1 != null)
         {
            _SafeStr_2800.assign(param1.getLocation());
         }
      }
      
      protected function set moveUpdateInterval(param1:int) : void
      {
         if(param1 <= 0)
         {
            param1 = 1;
         }
         _SafeStr_8024 = param1;
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         var _loc3_:IVector3d = null;
         if(param1 == null)
         {
            return;
         }
         super.processUpdateMessage(param1);
         var _loc2_:RoomObjectMoveUpdateMessage = param1 as RoomObjectMoveUpdateMessage;
         if(_loc2_ != null && _loc2_.skipPositionUpdate)
         {
            return;
         }
         if(param1.loc != null)
         {
            _SafeStr_2800.assign(param1.loc);
         }
         if(param1.loc != null)
         {
            _SafeStr_6945.x = 0;
            _SafeStr_6945.y = 0;
            _SafeStr_6945.z = 0;
         }
         if(_loc2_ == null)
         {
            return;
         }
         if(object != null)
         {
            if(param1.loc != null)
            {
               _loc3_ = _loc2_.targetLoc;
               moveUpdateInterval = isNaN(_loc2_.animationTime) ? 500 : _loc2_.animationTime;
               _changeTime = _lastUpdateTime;
               _SafeStr_6945.assign(_loc3_);
               _SafeStr_6945.sub(_SafeStr_2800);
            }
         }
      }
      
      protected function getLocationOffset() : IVector3d
      {
         return null;
      }
      
      override public function getEventTypes() : Array
      {
         var _loc1_:Array = ["ROME_SLIDE_ANIMATION"];
         return getAllEventTypes(super.getEventTypes(),_loc1_);
      }
      
      override public function update(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc5_:RoomObjectEvent = null;
         var _loc2_:IVector3d = getLocationOffset();
         var _loc4_:IRoomObjectModelController = object.getModelController();
         if(_loc4_ != null)
         {
            if(_loc2_ != null)
            {
               if(_liftAmount != _loc2_.z)
               {
                  _liftAmount = _loc2_.z;
                  _loc4_.setNumber("furniture_lift_amount",_liftAmount);
               }
            }
            else if(_liftAmount != 0)
            {
               _liftAmount = 0;
               _loc4_.setNumber("furniture_lift_amount",_liftAmount);
            }
         }
         if(_SafeStr_6945.length > 0 || _loc2_ != null)
         {
            _loc3_ = param1 - _changeTime;
            if(_loc3_ == _SafeStr_8024 >> 1)
            {
               _loc3_++;
            }
            if(_loc3_ > _SafeStr_8024)
            {
               _loc3_ = _SafeStr_8024;
            }
            if(_SafeStr_6945.length > 0)
            {
               helper_vector.assign(_SafeStr_6945);
               helper_vector.mul(_loc3_ / _SafeStr_8024);
               helper_vector.add(_SafeStr_2800);
            }
            else
            {
               helper_vector.assign(_SafeStr_2800);
            }
            if(_loc2_ != null)
            {
               helper_vector.add(_loc2_);
            }
            if(object != null)
            {
               object.setLocation(helper_vector);
            }
            if(_loc3_ == _SafeStr_8024)
            {
               _SafeStr_6945.x = 0;
               _SafeStr_6945.y = 0;
               _SafeStr_6945.z = 0;
            }
            _loc5_ = new RoomObjectMoveEvent("ROME_SLIDE_ANIMATION",object);
            eventDispatcher.dispatchEvent(_loc5_);
         }
         _lastUpdateTime = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2800 = "_-n1N"
 * @identifier _SafeStr_6945 = "_-q12"
 * @identifier _SafeStr_8024 = "_-Yq"
 */
