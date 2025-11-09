package com.sulake.room
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.object.RoomObject;
   
   public class RoomObjectManager implements IRoomObjectManager
   {
      
      private var _SafeStr_2247:_SafeCls_58;
      
      private var _SafeStr_7197:_SafeCls_58;
      
      public function RoomObjectManager()
      {
         super();
         _SafeStr_2247 = new _SafeCls_58();
         _SafeStr_7197 = new _SafeCls_58();
      }
      
      public function dispose() : void
      {
         reset();
         if(_SafeStr_2247 != null)
         {
            _SafeStr_2247.dispose();
            _SafeStr_2247 = null;
         }
         if(_SafeStr_7197 != null)
         {
            _SafeStr_7197.dispose();
            _SafeStr_7197 = null;
         }
      }
      
      public function createObject(param1:int, param2:uint, param3:String) : IRoomObjectController
      {
         var _loc4_:RoomObject = new RoomObject(param1,param2,param3);
         return addObject(String(param1),param3,_loc4_);
      }
      
      private function addObject(param1:String, param2:String, param3:IRoomObjectController) : IRoomObjectController
      {
         if(_SafeStr_2247.getValue(param1) != null)
         {
            param3.dispose();
            return null;
         }
         _SafeStr_2247.add(param1,param3);
         var _loc4_:_SafeCls_58 = getObjectsForType(param2);
         _loc4_.add(param1,param3);
         return param3;
      }
      
      private function getObjectsForType(param1:String, param2:Boolean = true) : _SafeCls_58
      {
         var _loc3_:_SafeCls_58 = _SafeStr_7197.getValue(param1);
         if(_loc3_ == null && param2)
         {
            _loc3_ = new _SafeCls_58();
            _SafeStr_7197.add(param1,_loc3_);
         }
         return _loc3_;
      }
      
      public function getObject(param1:int) : IRoomObjectController
      {
         return _SafeStr_2247.getValue(String(param1)) as IRoomObjectController;
      }
      
      public function getObjects() : Array
      {
         return _SafeStr_2247.getValues();
      }
      
      public function getObjectWithIndex(param1:int) : IRoomObjectController
      {
         return _SafeStr_2247.getWithIndex(param1) as IRoomObjectController;
      }
      
      public function getObjectCount() : int
      {
         return _SafeStr_2247.length;
      }
      
      public function getObjectCountForType(param1:String) : int
      {
         var _loc2_:_SafeCls_58 = getObjectsForType(param1,false);
         if(_loc2_ != null)
         {
            return _loc2_.length;
         }
         return 0;
      }
      
      public function getObjectWithIndexAndType(param1:int, param2:String) : IRoomObjectController
      {
         var _loc3_:_SafeCls_58 = getObjectsForType(param2,false);
         if(_loc3_ != null)
         {
            return _loc3_.getWithIndex(param1) as IRoomObjectController;
         }
         return null;
      }
      
      public function disposeObject(param1:int) : Boolean
      {
         var _loc4_:String = null;
         var _loc2_:_SafeCls_58 = null;
         var _loc3_:String = String(param1);
         var _loc5_:RoomObject = _SafeStr_2247.remove(_loc3_) as RoomObject;
         if(_loc5_ != null)
         {
            _loc4_ = _loc5_.getType();
            _loc2_ = getObjectsForType(_loc4_,false);
            if(_loc2_ != null)
            {
               _loc2_.remove(_loc3_);
            }
            _loc5_.dispose();
            return true;
         }
         return false;
      }
      
      public function reset() : void
      {
         var _loc2_:int = 0;
         var _loc4_:IRoomObjectController = null;
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_58 = null;
         if(_SafeStr_2247 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_2247.length)
            {
               _loc4_ = _SafeStr_2247.getWithIndex(_loc2_) as IRoomObjectController;
               if(_loc4_ != null)
               {
                  _loc4_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_2247.reset();
         }
         if(_SafeStr_7197 != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_7197.length)
            {
               _loc1_ = _SafeStr_7197.getWithIndex(_loc3_) as _SafeCls_58;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc3_++;
            }
            _SafeStr_7197.reset();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2247 = "_-tC"
 * @identifier _SafeStr_7197 = "_-X1q"
 */
