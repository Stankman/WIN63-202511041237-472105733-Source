package com.sulake.habbo.window.enum
{
   public class _SafeCls_6462
   {
      
      public static const _SafeStr_10590:String = "up, left";
      
      public static const UP_CENTER:String = "up, center";
      
      public static const UP_RIGHT:String = "up, right";
      
      public static const DOWN_LEFT:String = "down, left";
      
      public static const DOWN_CENTER:String = "down, center";
      
      public static const DOWN_RIGHT:String = "down, right";
      
      public static const _SafeStr_10307:String = "left, top";
      
      public static const _SafeStr_10754:String = "left, middle";
      
      public static const LEFT_BOTTOM:String = "left, bottom";
      
      public static const _SafeStr_10901:String = "right, top";
      
      public static const _SafeStr_10734:String = "right, middle";
      
      public static const RIGHT_BOTTOM:String = "right, bottom";
      
      public static const _SafeStr_10143:String = "up";
      
      public static const DOWN:String = "down";
      
      public static const _SafeStr_9723:String = "left";
      
      public static const RIGHT:String = "right";
      
      public static const _SafeStr_10657:String = "minimum";
      
      public static const _SafeStr_10335:String = "middle";
      
      public static const MAXIMUM:String = "maximum";
      
      public static const ALL:Array = ["up, left","up, center","up, right","down, left","down, center","down, right","left, top","left, middle","left, bottom","right, top","right, middle","right, bottom"];
      
      public function _SafeCls_6462()
      {
         super();
      }
      
      public static function directionFromPivot(param1:String) : String
      {
         return param1.substr(0,param1.indexOf(","));
      }
      
      public static function positionFromPivot(param1:String) : String
      {
         switch(param1)
         {
            case "up, left":
            case "down, left":
            case "left, top":
            case "right, top":
               return "minimum";
            case "up, right":
            case "down, right":
            case "left, bottom":
            case "right, bottom":
               return "maximum";
            default:
               return "middle";
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6462 = "_-Kz"
 * @identifier _SafeStr_9723 = "_-R1v"
 * @identifier _SafeStr_10143 = "_-Ap"
 * @identifier _SafeStr_10307 = "_-p1Y"
 * @identifier _SafeStr_10335 = "_-G2m"
 * @identifier _SafeStr_10590 = "_-1r"
 * @identifier _SafeStr_10657 = "_-Qv"
 * @identifier _SafeStr_10734 = "_-I2K"
 * @identifier _SafeStr_10754 = "_-Wo"
 * @identifier _SafeStr_10901 = "_-Bu"
 */
