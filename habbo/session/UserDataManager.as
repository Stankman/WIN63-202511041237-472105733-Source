package com.sulake.habbo.session
{
   import _SafePkg_432._SafeCls_842;
   import _SafePkg_166._SafeCls_1094;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.utils._SafeCls_58;
   
   public class UserDataManager implements _SafeCls_6149
   {
      
      private static const TYPE_USER:int = 1;
      
      private static const TYPE_PET:int = 2;
      
      private static const _SafeStr_10770:int = 3;
      
      private static const _SafeStr_10350:int = 4;
      
      private var _SafeStr_7579:_SafeCls_58;
      
      private var _SafeStr_7441:_SafeCls_58;
      
      private var _SafeStr_7786:_SafeCls_58;
      
      private var _SafeStr_2139:IConnection;
      
      public function UserDataManager()
      {
         super();
         _SafeStr_7579 = new _SafeCls_58();
         _SafeStr_7441 = new _SafeCls_58();
         _SafeStr_7786 = new _SafeCls_58();
      }
      
      public function dispose() : void
      {
         _SafeStr_2139 = null;
         _SafeStr_7579.dispose();
         _SafeStr_7579 = null;
         _SafeStr_7441.dispose();
         _SafeStr_7441 = null;
         _SafeStr_7786.dispose();
         _SafeStr_7786 = null;
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_2139 = param1;
      }
      
      public function getUserData(param1:int) : _SafeCls_6113
      {
         return getUserDataByType(param1,1);
      }
      
      public function getUserDataByType(param1:int, param2:int) : _SafeCls_6113
      {
         var _loc4_:_SafeCls_58 = _SafeStr_7579.getValue(param2);
         if(_loc4_ != null)
         {
            var _loc3_:_SafeCls_6113 = _loc4_.getValue(param1);
         }
         return null;
      }
      
      public function getUserDataByIndex(param1:int) : _SafeCls_6113
      {
         return _SafeStr_7441.getValue(param1);
      }
      
      public function getUserDataByName(param1:String) : _SafeCls_6113
      {
         for each(var _loc2_ in _SafeStr_7441)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getUserBadges(param1:int) : Array
      {
         if(_SafeStr_2139 != null)
         {
            _SafeStr_2139.send(new _SafeCls_1094(param1));
         }
         var _loc2_:Array = _SafeStr_7786.getValue(param1) as Array;
         if(_loc2_ == null)
         {
            _loc2_ = [];
         }
         return _loc2_;
      }
      
      public function setUserData(param1:_SafeCls_6113) : void
      {
         if(param1 == null)
         {
            return;
         }
         removeUserDataByRoomIndex(param1.roomObjectId);
         var _loc2_:_SafeCls_58 = _SafeStr_7579.getValue(param1.type);
         if(_loc2_ == null)
         {
            _loc2_ = new _SafeCls_58();
            _SafeStr_7579.add(param1.type,_loc2_);
         }
         _loc2_.add(param1.webID,param1);
         _SafeStr_7441.add(param1.roomObjectId,param1);
      }
      
      public function removeUserDataByRoomIndex(param1:int) : void
      {
         var _loc2_:_SafeCls_6113 = _SafeStr_7441.remove(param1);
         if(_loc2_ != null)
         {
            var _loc4_:_SafeCls_58 = _SafeStr_7579.getValue(_loc2_.type);
            if(_loc4_ != null)
            {
               var _loc3_:_SafeCls_6113 = null.remove(_loc2_.webID);
            }
         }
      }
      
      public function setUserBadges(param1:int, param2:Array) : void
      {
         _SafeStr_7786.remove(param1);
         _SafeStr_7786.add(param1,param2);
      }
      
      public function updateFigure(param1:int, param2:String, param3:String, param4:Boolean, param5:Boolean) : void
      {
         var _loc6_:_SafeCls_6113 = getUserDataByIndex(param1);
         if(_loc6_ != null)
         {
            _loc6_.figure = param2;
            _loc6_.sex = param3;
            _loc6_.hasSaddle = param4;
            _loc6_.isRiding = param5;
         }
      }
      
      public function updatePetLevel(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_6113 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.petLevel = param2;
         }
      }
      
      public function updatePetBreedingStatus(param1:int, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         var _loc6_:_SafeCls_6113 = getUserDataByIndex(param1);
         if(_loc6_ != null)
         {
            _loc6_.canBreed = param2;
            _loc6_.canHarvest = param3;
            _loc6_.canRevive = param4;
            _loc6_.hasBreedingPermission = param5;
         }
      }
      
      public function updateCustom(param1:int, param2:String) : void
      {
         var _loc3_:_SafeCls_6113 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.custom = param2;
         }
      }
      
      public function updateAchievementScore(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_6113 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.achievementScore = param2;
         }
      }
      
      public function updateNameByIndex(param1:int, param2:String) : void
      {
         var _loc3_:_SafeCls_6113 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.name = param2;
         }
      }
      
      public function getPetUserData(param1:int) : _SafeCls_6113
      {
         return getUserDataByType(param1,2);
      }
      
      public function getRentableBotUserData(param1:int) : _SafeCls_6113
      {
         return getUserDataByType(param1,4);
      }
      
      public function requestPetInfo(param1:int) : void
      {
         var _loc2_:_SafeCls_6113 = getPetUserData(param1);
         if(_loc2_ != null && _SafeStr_2139 != null)
         {
            _SafeStr_2139.send(new _SafeCls_842(_loc2_.webID));
         }
      }
      
      public function getAllUserIds() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _SafeStr_7441)
         {
            _loc2_.push(_loc1_.webID);
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_842 = "_-D2L"
 * @identifier _SafeCls_1094 = "_-Pa"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6149 = "_-K1Y"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_432 = "_-318"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_7441 = "_-328"
 * @identifier _SafeStr_7579 = "_-D18"
 * @identifier _SafeStr_7786 = "_-uK"
 * @identifier _SafeStr_10350 = "_-k1o"
 * @identifier _SafeStr_10770 = "_-k1w"
 */
