package com.sulake.habbo.groups.badge
{
   public class BadgeLayerOptions
   {
      
      private var _SafeStr_8289:int = -1;
      
      private var _SafeStr_9102:int = -1;
      
      private var _SafeStr_8650:int = -1;
      
      private var _SafeStr_7707:int = -1;
      
      private var _SafeStr_7671:int = -1;
      
      public function BadgeLayerOptions()
      {
         super();
      }
      
      public function setGrid(param1:int) : void
      {
         _SafeStr_7707 = Math.floor(param1 % 3);
         _SafeStr_7671 = Math.floor(param1 / 3);
      }
      
      public function clone() : BadgeLayerOptions
      {
         var _loc1_:BadgeLayerOptions = new BadgeLayerOptions();
         _loc1_._SafeStr_8289 = _SafeStr_8289;
         _loc1_._SafeStr_9102 = _SafeStr_9102;
         _loc1_._SafeStr_8650 = _SafeStr_8650;
         _loc1_._SafeStr_7707 = _SafeStr_7707;
         _loc1_._SafeStr_7671 = _SafeStr_7671;
         return _loc1_;
      }
      
      public function equalVisuals(param1:BadgeLayerOptions) : Boolean
      {
         if(param1 == null || _SafeStr_7707 != param1.gridX || _SafeStr_7671 != param1.gridY || _SafeStr_8650 != param1.colorIndex)
         {
            return false;
         }
         if(_SafeStr_8289 == 0 && param1.layerIndex != 0 || _SafeStr_8289 != 0 && param1.layerIndex == 0)
         {
            return false;
         }
         return true;
      }
      
      public function isGridEqual(param1:BadgeLayerOptions) : Boolean
      {
         if(param1.gridX == _SafeStr_7707 && param1.gridY == _SafeStr_7671)
         {
            return true;
         }
         return false;
      }
      
      public function get layerIndex() : int
      {
         return _SafeStr_8289;
      }
      
      public function set layerIndex(param1:int) : void
      {
         _SafeStr_8289 = param1;
      }
      
      public function get partIndex() : int
      {
         return _SafeStr_9102;
      }
      
      public function set partIndex(param1:int) : void
      {
         _SafeStr_9102 = param1;
      }
      
      public function get colorIndex() : int
      {
         return _SafeStr_8650;
      }
      
      public function set colorIndex(param1:int) : void
      {
         _SafeStr_8650 = param1;
      }
      
      public function get gridX() : int
      {
         return _SafeStr_7707;
      }
      
      public function set gridX(param1:int) : void
      {
         _SafeStr_7707 = param1;
      }
      
      public function get gridY() : int
      {
         return _SafeStr_7671;
      }
      
      public function set gridY(param1:int) : void
      {
         _SafeStr_7671 = param1;
      }
      
      public function get position() : int
      {
         return gridY * 3 + gridX;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7671 = "_-ee"
 * @identifier _SafeStr_7707 = "_-5z"
 * @identifier _SafeStr_8289 = "_-je"
 * @identifier _SafeStr_8650 = "_-sE"
 * @identifier _SafeStr_9102 = "_-U1Y"
 */
