package com.sulake.habbo.room.object.visualization.room.rasterizer.basic
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.animated.PlaneVisualizationAnimationLayer;
   import com.sulake.room.object.visualization.utils._SafeCls_5984;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class PlaneVisualization
   {
      
      private var _layers:Array = [];
      
      private var _geometry:IRoomGeometry = null;
      
      private var _SafeStr_6571:BitmapData;
      
      private var _cachedBitmapNormal:Vector3d = null;
      
      private var _SafeStr_8721:Boolean = false;
      
      private var _hasAnimationLayers:Boolean = false;
      
      public function PlaneVisualization(param1:Number, param2:int, param3:IRoomGeometry)
      {
         super();
         if(param2 < 0)
         {
            param2 = 0;
         }
         var _loc4_:int = 0;
         while(0 < param2)
         {
            _layers.push(null);
            _loc4_++;
         }
         _geometry = param3;
         _cachedBitmapNormal = new Vector3d();
      }
      
      public function get geometry() : IRoomGeometry
      {
         return _geometry;
      }
      
      public function get hasAnimationLayers() : Boolean
      {
         return _hasAnimationLayers;
      }
      
      public function dispose() : void
      {
         var _loc1_:int = 0;
         var _loc2_:_SafeCls_47 = null;
         if(_layers != null)
         {
            _loc1_ = 0;
            while(_loc1_ < _layers.length)
            {
               _loc2_ = _layers[_loc1_] as _SafeCls_47;
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
               _loc1_++;
            }
            _layers = null;
         }
         _geometry = null;
         if(_SafeStr_6571 != null)
         {
            _SafeStr_6571.dispose();
         }
         if(_cachedBitmapNormal != null)
         {
            _cachedBitmapNormal = null;
         }
      }
      
      public function clearCache() : void
      {
         var _loc2_:int = 0;
         var _loc3_:PlaneVisualizationLayer = null;
         var _loc1_:PlaneVisualizationAnimationLayer = null;
         if(!_SafeStr_8721)
         {
            return;
         }
         if(_SafeStr_6571 != null)
         {
            _SafeStr_6571.dispose();
            _SafeStr_6571 = null;
         }
         if(_cachedBitmapNormal != null)
         {
            _cachedBitmapNormal.assign(new Vector3d());
         }
         if(_layers != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _layers.length)
            {
               _loc3_ = _layers[_loc2_] as PlaneVisualizationLayer;
               _loc1_ = _layers[_loc2_] as PlaneVisualizationAnimationLayer;
               if(_loc3_ != null)
               {
                  _loc3_.clearCache();
               }
               else if(_loc1_ != null)
               {
                  _loc1_.clearCache();
               }
               _loc2_++;
            }
         }
         _SafeStr_8721 = false;
      }
      
      public function setLayer(param1:int, param2:PlaneMaterial, param3:uint, param4:int, param5:int = 0) : Boolean
      {
         if(param1 < 0 || param1 > _layers.length)
         {
            return false;
         }
         var _loc6_:_SafeCls_47 = _layers[param1] as _SafeCls_47;
         if(_loc6_ != null)
         {
            _loc6_.dispose();
            _loc6_ = null;
         }
         _loc6_ = new PlaneVisualizationLayer(param2,param3,param4,param5);
         _layers[param1] = _loc6_;
         return true;
      }
      
      public function setAnimationLayer(param1:int, param2:XML, param3:_SafeCls_5984) : Boolean
      {
         if(param1 < 0 || param1 > _layers.length)
         {
            return false;
         }
         var _loc4_:_SafeCls_47 = _layers[param1] as _SafeCls_47;
         if(_loc4_ != null)
         {
            _loc4_.dispose();
            _loc4_ = null;
         }
         _loc4_ = new PlaneVisualizationAnimationLayer(param2,param3);
         _layers[param1] = _loc4_;
         _hasAnimationLayers = true;
         return true;
      }
      
      public function getLayers() : Array
      {
         return _layers;
      }
      
      public function render(param1:BitmapData, param2:int, param3:int, param4:IVector3d, param5:Boolean, param6:int = 0, param7:int = 0, param8:int = 0, param9:int = 0, param10:Number = 0, param11:Number = 0, param12:int = 0) : BitmapData
      {
         if(param2 < 1)
         {
            param2 = 1;
         }
         if(param3 < 1)
         {
            param3 = 1;
         }
         if(param1 == null || param1.width != param2 || param1.height != param3)
         {
            param1 = null;
         }
         if(_SafeStr_6571 != null)
         {
            try
            {
               if(_SafeStr_6571.width == param2 && _SafeStr_6571.height == param3 && Vector3d.isEqual(_cachedBitmapNormal,param4))
               {
                  if(!hasAnimationLayers)
                  {
                     if(param1 != null)
                     {
                        param1.copyPixels(_SafeStr_6571,_SafeStr_6571.rect,new Point(0,0),null,null,false);
                        return param1;
                     }
                     return _SafeStr_6571;
                  }
               }
               else
               {
                  _SafeStr_6571.dispose();
                  _SafeStr_6571 = null;
               }
            }
            catch(e:Error)
            {
               _SafeStr_6571.dispose();
               _SafeStr_6571 = null;
               return null;
            }
         }
         _SafeStr_8721 = true;
         if(_SafeStr_6571 == null)
         {
            try
            {
               _SafeStr_6571 = new BitmapData(param2,param3,true,16777215);
            }
            catch(e:Error)
            {
               if(_SafeStr_6571)
               {
                  _SafeStr_6571.dispose();
               }
               _SafeStr_6571 = null;
               return null;
            }
         }
         else
         {
            _SafeStr_6571.fillRect(_SafeStr_6571.rect,16777215);
         }
         if(param1 == null)
         {
            param1 = _SafeStr_6571;
         }
         _cachedBitmapNormal.assign(param4);
         var _loc14_:int = 0;
         while(0 < _layers.length)
         {
            var _loc15_:PlaneVisualizationLayer = _layers[0] as PlaneVisualizationLayer;
            var _loc13_:PlaneVisualizationAnimationLayer = _layers[0] as PlaneVisualizationAnimationLayer;
            _loc14_++;
         }
         if(param1 != null && param1 != _SafeStr_6571)
         {
            _SafeStr_6571.copyPixels(param1,param1.rect,new Point(0,0),null,null,false);
            return param1;
         }
         return _SafeStr_6571;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5984 = "_-117"
 * @identifier _SafeStr_6571 = "_-Je"
 * @identifier _SafeStr_8721 = "_-5I"
 */
