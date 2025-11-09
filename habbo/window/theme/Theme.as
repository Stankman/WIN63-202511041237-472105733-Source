package com.sulake.habbo.window.theme
{
   import com.sulake.core.window.theme.PropertyMap;
   
   public class Theme
   {
      
      public static const NONE:String = "None";
      
      public static const ICON:String = "Icon";
      
      public static const LEGACY_BORDER:String = "Legacy border";
      
      public static const VOLTER:String = "Volter";
      
      public static const UBUNTU:String = "Ubuntu";
      
      public static const ILLUMINA_LIGHT:String = "Illumina Light";
      
      public static const ILLUMINA_DARK:String = "Illumina Dark";
      
      private var _name:String;
      
      private var _SafeStr_9540:Boolean;
      
      private var _SafeStr_8736:uint;
      
      private var _SafeStr_9260:uint;
      
      private var _SafeStr_8428:PropertyMap;
      
      public function Theme(param1:String, param2:Boolean, param3:uint, param4:uint, param5:PropertyMap)
      {
         super();
         _name = param1;
         _SafeStr_9540 = param2;
         _SafeStr_8736 = param3;
         _SafeStr_9260 = param4;
         _SafeStr_8428 = param5;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get isReal() : Boolean
      {
         return _SafeStr_9540;
      }
      
      public function get baseStyle() : uint
      {
         return _SafeStr_8736;
      }
      
      public function get styleCount() : uint
      {
         return _SafeStr_9260;
      }
      
      public function get propertyDefaults() : PropertyMap
      {
         return _SafeStr_8428;
      }
      
      public function coversStyle(param1:uint) : Boolean
      {
         return param1 >= _SafeStr_8736 && param1 < _SafeStr_8736 + _SafeStr_9260;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8428 = "_-N2P"
 * @identifier _SafeStr_8736 = "_-S1j"
 * @identifier _SafeStr_9260 = "_-t1e"
 * @identifier _SafeStr_9540 = "_-vc"
 */
