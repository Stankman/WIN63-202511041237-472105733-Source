package com.sulake.room.renderer
{
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.RoomGeometry;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6067 implements IRoomRenderer, _SafeCls_6066
   {
      
      private var _SafeStr_2247:_SafeCls_58;
      
      private var _SafeStr_6753:_SafeCls_58;
      
      private var _SafeStr_6578:_SafeCls_54;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9596:String = null;
      
      public function _SafeCls_6067(param1:_SafeCls_54)
      {
         super();
         _SafeStr_2247 = new _SafeCls_58();
         _SafeStr_6753 = new _SafeCls_58();
         if(param1 != null)
         {
            _SafeStr_6578 = param1;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get roomObjectVariableAccurateZ() : String
      {
         return _SafeStr_9596;
      }
      
      public function set roomObjectVariableAccurateZ(param1:String) : void
      {
         _SafeStr_9596 = param1;
      }
      
      public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_6278 = null;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6753 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_6753.length)
            {
               _loc1_ = _SafeStr_6753.getWithIndex(_loc2_) as _SafeCls_6278;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_6753.dispose();
            _SafeStr_6753 = null;
         }
         if(_SafeStr_2247 != null)
         {
            _SafeStr_2247.dispose();
            _SafeStr_2247 = null;
         }
         if(_SafeStr_6578 != null)
         {
            _SafeStr_6578 = null;
         }
         _disposed = true;
      }
      
      public function reset() : void
      {
         _SafeStr_2247.reset();
      }
      
      public function getRoomObjectIdentifier(param1:IRoomObject) : String
      {
         if(param1 != null)
         {
            return String(param1.getInstanceId());
         }
         return null;
      }
      
      public function feedRoomObject(param1:IRoomObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_2247.add(getRoomObjectIdentifier(param1),param1);
      }
      
      public function removeRoomObject(param1:IRoomObject) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_6278 = null;
         var _loc4_:String = getRoomObjectIdentifier(param1);
         _SafeStr_2247.remove(_loc4_);
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6753.length)
         {
            _loc2_ = _SafeStr_6753.getWithIndex(_loc3_) as _SafeCls_6278;
            if(_loc2_ != null)
            {
               _loc2_.roomObjectRemoved(_loc4_);
            }
            _loc3_++;
         }
      }
      
      public function getRoomObject(param1:String) : IRoomObject
      {
         return _SafeStr_2247.getValue(param1) as IRoomObject;
      }
      
      public function getRoomObjectWithIndex(param1:int) : IRoomObject
      {
         return _SafeStr_2247.getWithIndex(param1) as IRoomObject;
      }
      
      public function getRoomObjectIdWithIndex(param1:int) : String
      {
         return _SafeStr_2247.getKey(param1) as String;
      }
      
      public function getRoomObjectCount() : int
      {
         return _SafeStr_2247.length;
      }
      
      public function render() : void
      {
         var _loc3_:int = 0;
         var _loc2_:IRoomRenderingCanvas = null;
         var _loc1_:int = getTimer();
         ErrorReportStorage.addDebugData("Canvas count",String(_SafeStr_6753.length));
         _loc3_ = _SafeStr_6753.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _SafeStr_6753.getWithIndex(_loc3_) as IRoomRenderingCanvas;
            if(_loc2_ != null)
            {
               _loc2_.render(_loc1_);
            }
            _loc3_--;
         }
      }
      
      public function createCanvas(param1:int, param2:int, param3:int, param4:int) : IRoomRenderingCanvas
      {
         var _loc5_:IRoomRenderingCanvas = _SafeStr_6753.getValue(String(param1)) as IRoomRenderingCanvas;
         if(_loc5_ != null)
         {
            _loc5_.initialize(param2,param3);
            var _loc6_:RoomGeometry = _loc5_.geometry as RoomGeometry;
            if(_loc6_)
            {
               null.scale = param4;
            }
            return _loc5_;
         }
         _loc5_ = createCanvasInstance(param1,param2,param3,param4);
         _SafeStr_6753.add(String(param1),_loc5_);
         return _loc5_;
      }
      
      protected function createCanvasInstance(param1:int, param2:int, param3:int, param4:int) : IRoomRenderingCanvas
      {
         return new _SafeCls_6284(this,param1,param2,param3,param4);
      }
      
      public function getCanvas(param1:int) : IRoomRenderingCanvas
      {
         return _SafeStr_6753.getValue(String(param1)) as IRoomRenderingCanvas;
      }
      
      public function disposeCanvas(param1:int) : Boolean
      {
         var _loc2_:_SafeCls_6278 = _SafeStr_6753.remove(String(param1)) as _SafeCls_6278;
         if(_loc2_ != null)
         {
            _loc2_.dispose();
         }
         return false;
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_6278 = null;
         render();
         _loc3_ = _SafeStr_6753.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _SafeStr_6753.getWithIndex(_loc3_) as _SafeCls_6278;
            if(_loc2_ != null)
            {
               _loc2_.update();
            }
            _loc3_--;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6066 = "_-K2V"
 * @identifier _SafeCls_6067 = "_-K1D"
 * @identifier _SafeCls_6278 = "_-h1I"
 * @identifier _SafeCls_6284 = "_-Uu"
 * @identifier _SafeStr_2247 = "_-tC"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6753 = "_-417"
 * @identifier _SafeStr_9596 = "_-j1x"
 */
