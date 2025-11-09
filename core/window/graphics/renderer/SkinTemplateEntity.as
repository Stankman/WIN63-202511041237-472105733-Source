package com.sulake.core.window.graphics.renderer
{
   import flash.geom.Rectangle;
   
   public class SkinTemplateEntity implements ISkinTemplateEntity
   {
      
      protected var _SafeStr_2485:uint;
      
      protected var _name:String;
      
      protected var _SafeStr_2391:String;
      
      protected var _SafeStr_8468:Rectangle;
      
      public function SkinTemplateEntity(param1:String, param2:String, param3:uint, param4:Rectangle)
      {
         super();
         _SafeStr_2485 = param3;
         _name = param1;
         _SafeStr_2391 = param2;
         _SafeStr_8468 = param4;
      }
      
      public function get id() : uint
      {
         return _SafeStr_2485;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get region() : Rectangle
      {
         return _SafeStr_8468;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_8468 = "_-K1n"
 */
