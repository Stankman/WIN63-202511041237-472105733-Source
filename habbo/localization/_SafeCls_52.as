package com.sulake.habbo.localization
{
   import com.sulake.core.localization._SafeCls_51;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.utils._SafeCls_58;
   
   public interface _SafeCls_52 extends _SafeCls_51, IUnknown
   {
      
      function loadDefaultEmbedLocalizations(param1:String, param2:Boolean = false) : Boolean;
      
      function requestLocalizationInit() : void;
      
      function getActiveEnvironmentId() : String;
      
      function getExternalVariablesUrl() : String;
      
      function getExternalVariablesHash() : String;
      
      function getLocalizationWithParams(param1:String, param2:String = "", ... rest) : String;
      
      function getLocalizationWithParamMap(param1:String, param2:String = "", param3:_SafeCls_58 = null) : String;
      
      function getAchievementName(param1:String) : String;
      
      function getAchievementDesc(param1:String, param2:int) : String;
      
      function getAchievementInstruction(param1:String) : String;
      
      function getBadgeBaseName(param1:String) : String;
      
      function getBadgeName(param1:String) : String;
      
      function getBadgeDesc(param1:String) : String;
      
      function setBadgePointLimit(param1:String, param2:int) : void;
      
      function getPreviousLevelBadgeId(param1:String) : String;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-12t"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_58 = "_-jO"
 */
