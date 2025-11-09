package com.sulake.habbo.room.object.visualization.pet
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.room.object.visualization.data.*;
   import com.sulake.room.utils._SafeCls_2114;
   
   public class PetAnimationSizeData extends AnimationSizeData
   {
      
      public static const _SafeStr_10292:int = -1;
      
      private var _SafeStr_7650:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7523:_SafeCls_58 = new _SafeCls_58();
      
      private var _defaultPosture:String;
      
      public function PetAnimationSizeData(param1:int, param2:int)
      {
         super(param1,param2);
      }
      
      public function definePostures(param1:XML) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         if(_SafeCls_2114.checkRequiredAttributes(param1,["defaultPosture"]))
         {
            _defaultPosture = param1.@defaultPosture;
         }
         else
         {
            _defaultPosture = null;
         }
         var _loc3_:Array = ["id","animationId"];
         var _loc4_:XMLList = param1.posture;
         var _loc5_:int = 0;
         while(0 < _loc4_.length())
         {
            var _loc2_:XML = _loc4_[0];
            if(!_SafeCls_2114.checkRequiredAttributes(null,_loc3_))
            {
               return false;
            }
            var _loc6_:String = String(null.@id);
            var _loc7_:int = int(null.@animationId);
            _SafeStr_7650.add(null,0);
            if(_defaultPosture == null)
            {
               _defaultPosture = null;
            }
            _loc5_++;
         }
         if(_SafeStr_7650.getValue(_defaultPosture) == null)
         {
            return false;
         }
         return true;
      }
      
      public function defineGestures(param1:XML) : Boolean
      {
         var _loc2_:int = 0;
         var _loc7_:XML = null;
         var _loc3_:String = null;
         var _loc5_:int = 0;
         if(param1 == null)
         {
            return true;
         }
         var _loc4_:Array = ["id","animationId"];
         var _loc6_:XMLList = param1.gesture;
         _loc2_ = 0;
         while(_loc2_ < _loc6_.length())
         {
            _loc7_ = _loc6_[_loc2_];
            if(!_SafeCls_2114.checkRequiredAttributes(_loc7_,_loc4_))
            {
               return false;
            }
            _loc3_ = String(_loc7_.@id);
            _loc5_ = int(_loc7_.@animationId);
            _SafeStr_7523.add(_loc3_,_loc5_);
            _loc2_++;
         }
         return true;
      }
      
      public function getAnimationForPosture(param1:String) : int
      {
         if(_SafeStr_7650.getValue(param1) == null)
         {
            param1 = _defaultPosture;
         }
         return _SafeStr_7650.getValue(param1);
      }
      
      public function getGestureDisabled(param1:String) : Boolean
      {
         if(param1 == "ded")
         {
            return true;
         }
         return false;
      }
      
      public function getAnimationForGesture(param1:String) : int
      {
         if(_SafeStr_7523.getValue(param1) == null)
         {
            return -1;
         }
         return _SafeStr_7523.getValue(param1);
      }
      
      public function getPostureForAnimation(param1:int, param2:Boolean) : String
      {
         if(param1 >= 0 && param1 < _SafeStr_7650.length)
         {
            return _SafeStr_7650.getKey(param1);
         }
         return param2 ? _defaultPosture : null;
      }
      
      public function getGestureForAnimation(param1:int) : String
      {
         if(param1 >= 0 && param1 < _SafeStr_7523.length)
         {
            return _SafeStr_7523.getKey(param1);
         }
         return null;
      }
      
      public function getGestureForAnimationId(param1:int) : String
      {
         for each(var _loc2_ in _SafeStr_7523.getKeys())
         {
            if(_SafeStr_7523.getValue(_loc2_) == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getPostureCount() : int
      {
         return _SafeStr_7650.length;
      }
      
      public function getGestureCount() : int
      {
         return _SafeStr_7523.length;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2114 = "_-A1j"
 * @identifier _SafeStr_7523 = "_-c1I"
 * @identifier _SafeStr_7650 = "_-Pn"
 * @identifier _SafeStr_10292 = "_-31I"
 */
