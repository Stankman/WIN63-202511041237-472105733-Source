package com.sulake.habbo.room.object.visualization.room.mask
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.object.visualization.utils.IGraphicAsset;
   import com.sulake.room.utils.IVector3d;
   
   public class PlaneMask
   {
      
      private var _SafeStr_7245:_SafeCls_58;
      
      private var _SafeStr_6892:Array = [];
      
      private var _SafeStr_2859:_SafeCls_58;
      
      private var _SafeStr_7765:PlaneMaskVisualization = null;
      
      private var _SafeStr_9355:int = -1;
      
      public function PlaneMask()
      {
         super();
         _SafeStr_7245 = new _SafeCls_58();
         _SafeStr_2859 = new _SafeCls_58();
      }
      
      public function dispose() : void
      {
         var _loc2_:PlaneMaskVisualization = null;
         var _loc1_:int = 0;
         if(_SafeStr_7245 != null)
         {
            _loc2_ = null;
            _loc1_ = 0;
            while(_loc1_ < _SafeStr_7245.length)
            {
               _loc2_ = _SafeStr_7245.getWithIndex(_loc1_) as PlaneMaskVisualization;
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
               _loc1_++;
            }
            _SafeStr_7245.dispose();
            _SafeStr_7245 = null;
         }
         _SafeStr_7765 = null;
         _SafeStr_6892 = null;
      }
      
      public function createMaskVisualization(param1:int) : PlaneMaskVisualization
      {
         if(_SafeStr_7245.getValue(String(param1)) != null)
         {
            return null;
         }
         var _loc2_:PlaneMaskVisualization = new PlaneMaskVisualization();
         _SafeStr_7245.add(String(param1),_loc2_);
         _SafeStr_6892.push(param1);
         _SafeStr_6892.sort();
         return _loc2_;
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
      
      protected function getMaskVisualization(param1:int) : PlaneMaskVisualization
      {
         if(param1 == _SafeStr_9355)
         {
            return _SafeStr_7765;
         }
         var _loc2_:int = getSizeIndex(param1);
         if(_loc2_ < _SafeStr_6892.length)
         {
            _SafeStr_7765 = _SafeStr_7245.getValue(String(_SafeStr_6892[_loc2_])) as PlaneMaskVisualization;
         }
         else
         {
            _SafeStr_7765 = null;
         }
         _SafeStr_9355 = param1;
         return _SafeStr_7765;
      }
      
      public function getGraphicAsset(param1:Number, param2:IVector3d) : IGraphicAsset
      {
         var _loc3_:PlaneMaskVisualization = getMaskVisualization(param1);
         if(_loc3_ == null)
         {
            return null;
         }
         return _loc3_.getAsset(param2);
      }
      
      public function getAssetName(param1:int) : String
      {
         return _SafeStr_2859.getValue(param1);
      }
      
      public function setAssetName(param1:int, param2:String) : void
      {
         _SafeStr_2859.add(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2859 = "_-J1F"
 * @identifier _SafeStr_6892 = "_-N2O"
 * @identifier _SafeStr_7245 = "_-HR"
 * @identifier _SafeStr_7765 = "_-42a"
 * @identifier _SafeStr_9355 = "_-T1E"
 */
