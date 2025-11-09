package com.sulake.habbo.utils
{
   import com.sulake.habbo.localization._SafeCls_52;
   
   public class FriendlyTime
   {
      
      private static const _SafeStr_10393:uint = 60;
      
      private static const _SafeStr_10337:uint = 3600;
      
      private static const _SafeStr_10266:uint = 86400;
      
      private static const _SafeStr_10906:uint = 604800;
      
      private static const MONTH_IN_SECONDS:uint = 2592000;
      
      private static const YEAR_IN_SECONDS:uint = 31536000;
      
      public function FriendlyTime()
      {
         super();
      }
      
      public static function getFriendlyTime(param1:_SafeCls_52, param2:Number, param3:String = "", param4:int = 3) : String
      {
         if(param2 > param4 * 31536000)
         {
            return getLocalization(param1,"friendlytime.years" + param3,Math.round(param2 / 31536000));
         }
         if(param2 > param4 * 2592000)
         {
            return getLocalization(param1,"friendlytime.months" + param3,Math.round(param2 / 2592000));
         }
         if(param2 > param4 * 86400)
         {
            return getLocalization(param1,"friendlytime.days" + param3,Math.round(param2 / 86400));
         }
         if(param2 > param4 * 3600)
         {
            return getLocalization(param1,"friendlytime.hours" + param3,Math.round(param2 / 3600));
         }
         if(param2 > param4 * 60)
         {
            return getLocalization(param1,"friendlytime.minutes" + param3,Math.round(param2 / 60));
         }
         return getLocalization(param1,"friendlytime.seconds" + param3,Math.round(param2));
      }
      
      public static function getShortFriendlyTime(param1:_SafeCls_52, param2:Number, param3:String = "", param4:int = 3) : String
      {
         if(param2 > param4 * 31536000)
         {
            return getLocalization(param1,"friendlytime.years.short" + param3,Math.round(param2 / 31536000));
         }
         if(param2 > param4 * 2592000)
         {
            return getLocalization(param1,"friendlytime.months.short" + param3,Math.round(param2 / 2592000));
         }
         if(param2 > param4 * 86400)
         {
            return getLocalization(param1,"friendlytime.days.short" + param3,Math.round(param2 / 86400));
         }
         if(param2 > param4 * 3600)
         {
            return getLocalization(param1,"friendlytime.hours.short" + param3,Math.round(param2 / 3600));
         }
         if(param2 > param4 * 60)
         {
            return getLocalization(param1,"friendlytime.minutes.short" + param3,Math.round(param2 / 60));
         }
         return getLocalization(param1,"friendlytime.seconds.short" + param3,Math.round(param2));
      }
      
      public static function getLocalization(param1:_SafeCls_52, param2:String, param3:int) : String
      {
         return param1.getLocalizationWithParams(param2,param2,"amount",param3.toString());
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeStr_10266 = "_-E22"
 * @identifier _SafeStr_10337 = "_-62X"
 * @identifier _SafeStr_10393 = "_-52d"
 * @identifier _SafeStr_10906 = "_-M2I"
 */
