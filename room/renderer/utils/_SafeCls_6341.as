package com.sulake.room.renderer.utils
{
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.ISortableSprite;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6341 implements ISortableSprite
   {
      
      public static const _SafeStr_11010:Number = 100000000;
      
      private var _SafeStr_2146:int = 0;
      
      private var _SafeStr_2143:int = 0;
      
      private var _SafeStr_2142:Number = 0;
      
      public var name:String = "";
      
      private var _SafeStr_7365:IRoomObjectSprite = null;
      
      public function _SafeCls_6341()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_7365 = null;
         _SafeStr_2142 = -100000000;
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function set x(param1:int) : void
      {
         _SafeStr_2146 = param1;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
      
      public function set y(param1:int) : void
      {
         _SafeStr_2143 = param1;
      }
      
      public function get z() : Number
      {
         return _SafeStr_2142;
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_2142 = param1;
      }
      
      public function get sprite() : IRoomObjectSprite
      {
         return _SafeStr_7365;
      }
      
      public function set sprite(param1:IRoomObjectSprite) : void
      {
         _SafeStr_7365 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6341 = "_-8y"
 * @identifier _SafeStr_2142 = "_-6F"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_7365 = "_-L1n"
 * @identifier _SafeStr_11010 = "_-E0"
 */
