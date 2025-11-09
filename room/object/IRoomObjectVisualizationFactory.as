package com.sulake.room.object
{
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.room.object.visualization.IRoomObjectGraphicVisualization;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.utils._SafeCls_5984;
   
   public interface IRoomObjectVisualizationFactory extends IUnknown
   {
      
      function createRoomObjectVisualization(param1:String) : IRoomObjectGraphicVisualization;
      
      function createGraphicAssetCollection() : _SafeCls_5984;
      
      function getRoomObjectVisualizationData(param1:String, param2:String, param3:XML) : IRoomObjectVisualizationData;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5984 = "_-117"
 */
