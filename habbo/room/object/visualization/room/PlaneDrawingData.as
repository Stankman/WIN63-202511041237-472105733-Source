package com.sulake.habbo.room.object.visualization.room
{
   import com.sulake.room.object.visualization._SafeCls_1703;
   import flash.geom.Point;
   
   public class PlaneDrawingData implements _SafeCls_1703
   {
      
      private var _SafeStr_2142:Number;
      
      private var _SafeStr_2853:Vector.<Point>;
      
      private var _color:uint;
      
      private var _SafeStr_8168:Array;
      
      private var _SafeStr_8264:Array;
      
      private var _SafeStr_8139:Array;
      
      private var _SafeStr_8137:Array;
      
      private var _SafeStr_9946:Boolean = false;
      
      private var _SafeStr_2859:Array = [];
      
      public function PlaneDrawingData(param1:PlaneDrawingData = null, param2:uint = 0, param3:Boolean = false)
      {
         super();
         _SafeStr_8168 = [];
         _SafeStr_8264 = [];
         _SafeStr_8139 = [];
         _SafeStr_8137 = [];
         if(param1 != null)
         {
            _SafeStr_8168 = param1._SafeStr_8168;
            _SafeStr_8264 = param1._SafeStr_8264;
            _SafeStr_8139 = param1._SafeStr_8139;
            _SafeStr_8137 = param1._SafeStr_8137;
         }
         _color = param2;
         _SafeStr_9946 = param3;
      }
      
      public function addMask(param1:String, param2:Point, param3:Boolean, param4:Boolean) : void
      {
         _SafeStr_8168.push(param1);
         _SafeStr_8264.push(param2);
         _SafeStr_8139.push(param3);
         _SafeStr_8137.push(param4);
      }
      
      public function addAssetColumn(param1:Array) : void
      {
         _SafeStr_2859.push(param1);
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_2142 = param1;
      }
      
      public function get z() : Number
      {
         return _SafeStr_2142;
      }
      
      public function set cornerPoints(param1:Vector.<Point>) : void
      {
         _SafeStr_2853 = param1;
      }
      
      public function get cornerPoints() : Vector.<Point>
      {
         return _SafeStr_2853;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get maskAssetNames() : Array
      {
         return _SafeStr_8168;
      }
      
      public function get maskAssetLocations() : Array
      {
         return _SafeStr_8264;
      }
      
      public function get maskAssetFlipHs() : Array
      {
         return _SafeStr_8139;
      }
      
      public function get maskAssetFlipVs() : Array
      {
         return _SafeStr_8137;
      }
      
      public function isBottomAligned() : Boolean
      {
         return _SafeStr_9946;
      }
      
      public function get assetNameColumns() : Array
      {
         return _SafeStr_2859;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1703 = "_-El"
 * @identifier _SafeStr_2142 = "_-6F"
 * @identifier _SafeStr_2853 = "_-71P"
 * @identifier _SafeStr_2859 = "_-J1F"
 * @identifier _SafeStr_8137 = "_-B1X"
 * @identifier _SafeStr_8139 = "_-31J"
 * @identifier _SafeStr_8168 = "_-8T"
 * @identifier _SafeStr_8264 = "_-P7"
 * @identifier _SafeStr_9946 = "_-42A"
 */
