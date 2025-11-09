package com.sulake.habbo.room.object.visualization.data
{
   import flash.utils.Dictionary;
   
   public class _SafeCls_6159
   {
      
      private var _offsetX:Dictionary = new Dictionary();
      
      private var _offsetY:Dictionary = new Dictionary();
      
      public function _SafeCls_6159()
      {
         super();
      }
      
      public function getOffsetX(param1:int, param2:int) : int
      {
         if(_offsetX[param1] == null)
         {
            return param2;
         }
         return _offsetX[param1];
      }
      
      public function getOffsetY(param1:int, param2:int) : int
      {
         if(_offsetY[param1] == null)
         {
            return param2;
         }
         return _offsetY[param1];
      }
      
      public function setOffset(param1:int, param2:int, param3:int) : void
      {
         _offsetX[param1] = param2;
         _offsetY[param1] = param3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6159 = "_-51A"
 */
