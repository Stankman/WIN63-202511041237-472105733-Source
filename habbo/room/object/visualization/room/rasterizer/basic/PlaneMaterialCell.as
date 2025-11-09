package com.sulake.habbo.room.object.visualization.room.rasterizer.basic
{
   import com.sulake.room.object.visualization.utils.IGraphicAsset;
   import com.sulake.room.utils.IVector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class PlaneMaterialCell
   {
      
      private var _SafeStr_6571:BitmapData = null;
      
      private var _SafeStr_7161:PlaneTexture;
      
      private var _SafeStr_7966:Array = [];
      
      private var _SafeStr_7932:Array = [];
      
      private var _SafeStr_8626:int = 0;
      
      public function PlaneMaterialCell(param1:PlaneTexture, param2:Array = null, param3:Array = null, param4:int = 0)
      {
         super();
         _SafeStr_7161 = param1;
         if(param2 != null && param2.length > 0 && param4 > 0)
         {
            var _loc6_:int = 0;
            _loc6_ = 0;
            while(0 < param2.length)
            {
               var _loc7_:IGraphicAsset = param2[0] as IGraphicAsset;
               if(_loc7_ != null)
               {
                  _SafeStr_7932.push(null);
               }
               _loc6_++;
            }
            if(_SafeStr_7932.length > 0)
            {
               if(param3 != null)
               {
                  _loc6_ = 0;
                  while(0 < param3.length)
                  {
                     var _loc5_:Point = param3[0] as Point;
                     if(_loc5_ != null)
                     {
                        _SafeStr_7966.push(new Point(null.x,null.y));
                     }
                     _loc6_++;
                  }
               }
               _SafeStr_8626 = param4;
            }
         }
      }
      
      public function get isStatic() : Boolean
      {
         return _SafeStr_8626 == 0;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7161 != null)
         {
            _SafeStr_7161.dispose();
            _SafeStr_7161 = null;
         }
         if(_SafeStr_6571 != null)
         {
            _SafeStr_6571.dispose();
            _SafeStr_6571 = null;
         }
         _SafeStr_7932 = null;
         _SafeStr_7966 = null;
      }
      
      public function clearCache() : void
      {
         if(_SafeStr_6571 != null)
         {
            _SafeStr_6571.dispose();
            _SafeStr_6571 = null;
         }
      }
      
      public function getHeight(param1:IVector3d) : int
      {
         if(_SafeStr_7161 != null)
         {
            var _loc2_:BitmapData = _SafeStr_7161.getBitmap(param1);
         }
         return 0;
      }
      
      public function render(param1:IVector3d, param2:int, param3:int) : BitmapData
      {
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc15_:Number = NaN;
         if(_SafeStr_7161 != null)
         {
            var _loc16_:BitmapData = _SafeStr_7161.getBitmap(param1);
            try
            {
            }
            catch(e:Error)
            {
               return null;
            }
         }
         return null;
      }
      
      public function getAssetName(param1:IVector3d) : String
      {
         return _SafeStr_7161 == null ? null : _SafeStr_7161.getAssetName(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6571 = "_-Je"
 * @identifier _SafeStr_7161 = "_-U1"
 * @identifier _SafeStr_7932 = "_-qb"
 * @identifier _SafeStr_7966 = "_-71B"
 * @identifier _SafeStr_8626 = "_-6A"
 */
