package com.sulake.habbo.room.object.visualization.room.rasterizer.basic
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.utils.IRoomGeometry;
   
   public class Plane
   {
      
      private var _SafeStr_7082:_SafeCls_58;
      
      private var _SafeStr_6892:Array = [];
      
      private var _SafeStr_7771:PlaneVisualization = null;
      
      private var _SafeStr_9355:int = -1;
      
      public function Plane()
      {
         super();
         _SafeStr_7082 = new _SafeCls_58();
      }
      
      public function isStatic(param1:int) : Boolean
      {
         return true;
      }
      
      public function dispose() : void
      {
         var _loc1_:PlaneVisualization = null;
         var _loc2_:int = 0;
         if(_SafeStr_7082 != null)
         {
            _loc1_ = null;
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_7082.length)
            {
               _loc1_ = _SafeStr_7082.getWithIndex(_loc2_) as PlaneVisualization;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_7082.dispose();
            _SafeStr_7082 = null;
         }
         _SafeStr_7771 = null;
         _SafeStr_6892 = null;
      }
      
      public function clearCache() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PlaneVisualization = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7082.length)
         {
            _loc1_ = _SafeStr_7082.getWithIndex(_loc2_) as PlaneVisualization;
            if(_loc1_ != null)
            {
               _loc1_.clearCache();
            }
            _loc2_++;
         }
      }
      
      public function createPlaneVisualization(param1:int, param2:int, param3:IRoomGeometry) : PlaneVisualization
      {
         if(_SafeStr_7082.getValue(String(param1)) != null)
         {
            return null;
         }
         var _loc4_:PlaneVisualization = new PlaneVisualization(param1,param2,param3);
         _SafeStr_7082.add(String(param1),_loc4_);
         _SafeStr_6892.push(param1);
         _SafeStr_6892.sort();
         return _loc4_;
      }
      
      private function getSizeIndex(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:* = 0;
         _loc3_ = 1;
         while(_loc3_ < _SafeStr_6892.length)
         {
            if(_SafeStr_6892[_loc3_] > param1)
            {
               if(_SafeStr_6892[_loc3_] - param1 < param1 - _SafeStr_6892[_loc3_ - 1])
               {
                  _loc2_ = _loc3_;
               }
               break;
            }
            _loc2_ = _loc3_;
            _loc3_++;
         }
         return _loc2_;
      }
      
      protected function getPlaneVisualization(param1:int) : PlaneVisualization
      {
         if(param1 == _SafeStr_9355)
         {
            return _SafeStr_7771;
         }
         var _loc2_:int = getSizeIndex(param1);
         if(_loc2_ < _SafeStr_6892.length)
         {
            _SafeStr_7771 = _SafeStr_7082.getValue(String(_SafeStr_6892[_loc2_])) as PlaneVisualization;
         }
         else
         {
            _SafeStr_7771 = null;
         }
         _SafeStr_9355 = param1;
         return _SafeStr_7771;
      }
      
      public function getLayers() : Array
      {
         return getPlaneVisualization(_SafeStr_9355).getLayers();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_6892 = "_-N2O"
 * @identifier _SafeStr_7082 = "_-Q1B"
 * @identifier _SafeStr_7771 = "_-1U"
 * @identifier _SafeStr_9355 = "_-T1E"
 */
