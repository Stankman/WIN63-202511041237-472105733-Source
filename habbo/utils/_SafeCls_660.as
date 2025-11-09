package com.sulake.habbo.utils
{
   import com.sulake.habbo.utils.air.INativeApplicationProxy;
   import flash.system.Capabilities;
   
   public class _SafeCls_660
   {
      
      public static const DEVICE_TYPE_PHONE:int = 0;
      
      public static const DEVICE_TYPE_TABLET:int = 1;
      
      public static const DEVICE_TYPE_DESKTOP:int = 2;
      
      public static const PLATFORM_DESKTOP:int = -1;
      
      public static const PLATFORM_ANDROID:int = 0;
      
      public static const PLATFORM_IOS:int = 1;
      
      private static const MAX_DYNAMIC_TEXTURE_DIMENSION_SD:int = 512;
      
      private static const MAX_DYNAMIC_TEXTURE_DIMENSION_HD:int = 2048;
      
      private static const ORIGINAL_DPI_IPHONE_RETINA:int = 326;
      
      private static const ORIGINAL_DPI_IPAD_RETINA:int = 264;
      
      private static var _SafeStr_3537:Number;
      
      private static var _SafeStr_4013:Number;
      
      private static var _SafeStr_2390:int = -1;
      
      private static var _SafeStr_2229:int = -1;
      
      private static var _SafeStr_2609:Boolean;
      
      private static var _SafeStr_3140:INativeApplicationProxy;
      
      public static var PHONE_SCALE_FACTOR:Number = 0.65;
      
      public function _SafeCls_660()
      {
         super();
      }
      
      public static function init() : void
      {
         initOs();
         initScale();
         initDeviceType();
         initLowMem();
      }
      
      public static function set nativeApplicationProxy(param1:INativeApplicationProxy) : void
      {
         _SafeStr_3140 = param1;
      }
      
      public static function get nativeApplicationProxy() : INativeApplicationProxy
      {
         return _SafeStr_3140;
      }
      
      public static function get isDeviceHD() : Boolean
      {
         if(Math.max(Capabilities.screenResolutionX,Capabilities.screenResolutionY) < 1600)
         {
            return false;
         }
         return scale > 0.75;
      }
      
      public static function get isSmallScreenDevice() : Boolean
      {
         return !isDeviceHD || isPhone();
      }
      
      public static function get isWideScreenDevice() : Boolean
      {
         return false;
      }
      
      public static function get requiresWideMargins() : Boolean
      {
         return isiPhoneX;
      }
      
      public static function get isiPhoneX() : Boolean
      {
         return false;
      }
      
      public static function get isLowMemoryDevice() : Boolean
      {
         return _SafeStr_2609;
      }
      
      public static function smartScaleFactor() : int
      {
         return isDeviceHD ? 2 : 1;
      }
      
      public static function get scale() : Number
      {
         return _SafeStr_3537;
      }
      
      public static function evenScale(param1:int) : int
      {
         param1 *= scale;
         return (param1 | 1) - 1;
      }
      
      public static function get maxDynamicTextureDimension() : int
      {
         return isLowMemoryDevice ? 512 : 2048;
      }
      
      public static function isAndroid() : Boolean
      {
         return platformId() == 0;
      }
      
      public static function isIos() : Boolean
      {
         return platformId() == 1;
      }
      
      public static function isDesktop() : Boolean
      {
         return platformId() == -1;
      }
      
      public static function isPhone() : Boolean
      {
         return _SafeStr_2390 == 0;
      }
      
      public static function platformId() : int
      {
         return _SafeStr_2229;
      }
      
      public static function platformString() : String
      {
         switch(_SafeStr_2229 - -1)
         {
            case 0:
               return "desktop";
            case 1:
               return "android";
            case 2:
               return "ios";
            default:
               return "unknown";
         }
      }
      
      public static function deviceType() : int
      {
         return _SafeStr_2390;
      }
      
      private static function initOs() : void
      {
         var _loc1_:String = Capabilities.version.toLowerCase();
         if(_loc1_.indexOf("and") > -1)
         {
            _SafeStr_2229 = 0;
            return;
         }
         if(_loc1_.indexOf("ios") > -1)
         {
            _SafeStr_2229 = 1;
            return;
         }
         _SafeStr_2229 = -1;
      }
      
      public static function initScale() : void
      {
      }
      
      private static function initDeviceType() : void
      {
         var _loc1_:String = Capabilities.version.toLowerCase();
         if(_loc1_.indexOf("win") > -1 || _loc1_.indexOf("mac") > -1 || _loc1_.indexOf("lnx") > -1)
         {
            _SafeStr_2390 = 2;
            return;
         }
         _SafeStr_2390 = 0;
      }
      
      private static function initLowMem() : void
      {
         var _loc1_:Array = null;
         var _loc2_:String = null;
         if(_SafeStr_2229 == 1)
         {
            _loc1_ = ["iPhone4,1","iPad2,1","iPad2,2","iPad2,3","iPad2,4","iPad2,5","iPad2,6","iPad2,7","iPod5,1"];
            _loc2_ = Capabilities.os;
            for each(var _loc3_ in _loc1_)
            {
               if(_loc2_.indexOf(_loc3_) != -1)
               {
                  _SafeStr_2609 = true;
                  return;
               }
            }
            _SafeStr_2609 = false;
         }
         else if(_SafeStr_2229 != 0)
         {
         }
      }
      
      private static function isLowMemProfile(param1:String) : Boolean
      {
         var _loc2_:Array = ["baseline","baselineConstrained"];
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isIOSSimulator() : Boolean
      {
         return isIos() && Capabilities.os.indexOf("x86") != -1;
      }
      
      public static function getDeviceStringForLogging() : String
      {
         var _loc1_:String = null;
         if(isAndroid())
         {
            _loc1_ += "ANDROID";
         }
         else if(isIos())
         {
            _loc1_ += "IOS";
         }
         else
         {
            _loc1_ += "FLASH";
         }
         _loc1_ += ".";
         if(isDesktop())
         {
            _loc1_ += "UNKNOWN";
         }
         else if(isPhone())
         {
            _loc1_ += "PHONE";
         }
         else
         {
            _loc1_ += "TABLET";
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_660 = "_-H2f"
 * @identifier _SafeStr_2229 = "_-91q"
 * @identifier _SafeStr_2390 = "_-n1n"
 * @identifier _SafeStr_2609 = "_-419"
 * @identifier _SafeStr_3140 = "_-kS"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_4013 = "_-xp"
 */
