package com.sulake.habbo.session
{
   public interface _SafeCls_6149
   {
      
      function setUserData(param1:_SafeCls_6113) : void;
      
      function getUserData(param1:int) : _SafeCls_6113;
      
      function getUserDataByType(param1:int, param2:int) : _SafeCls_6113;
      
      function getUserDataByIndex(param1:int) : _SafeCls_6113;
      
      function getUserDataByName(param1:String) : _SafeCls_6113;
      
      function getUserBadges(param1:int) : Array;
      
      function removeUserDataByRoomIndex(param1:int) : void;
      
      function setUserBadges(param1:int, param2:Array) : void;
      
      function updateFigure(param1:int, param2:String, param3:String, param4:Boolean, param5:Boolean) : void;
      
      function updatePetLevel(param1:int, param2:int) : void;
      
      function updatePetBreedingStatus(param1:int, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void;
      
      function updateCustom(param1:int, param2:String) : void;
      
      function updateAchievementScore(param1:int, param2:int) : void;
      
      function updateNameByIndex(param1:int, param2:String) : void;
      
      function getPetUserData(param1:int) : _SafeCls_6113;
      
      function getRentableBotUserData(param1:int) : _SafeCls_6113;
      
      function requestPetInfo(param1:int) : void;
      
      function getAllUserIds() : Array;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6149 = "_-K1Y"
 */
