package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   
   public class _SafeCls_6100 implements IRoomObjectVisualizationData
   {
      
      private var _assets:_SafeCls_55;
      
      public function _SafeCls_6100()
      {
         super();
      }
      
      public function dispose() : void
      {
         _assets = null;
      }
      
      public function initialize(param1:XML) : Boolean
      {
         return true;
      }
      
      public function set assets(param1:_SafeCls_55) : void
      {
         _assets = param1;
      }
      
      public function get assets() : _SafeCls_55
      {
         return _assets;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_6100 = "_-n1e"
 */
