package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2014
   {
      
      public static var _SafeStr_4025:int = 0;
      
      public static var _SafeStr_4246:int = 1;
      
      public static var _SafeStr_4158:int = 2;
      
      public static var _SafeStr_2339:int = 0;
      
      public static var _SafeStr_3168:int = 1;
      
      private var _items:Array;
      
      private var _SafeStr_2939:String;
      
      private var _SafeStr_3408:String;
      
      private var _SafeStr_3255:int;
      
      private var _SafeStr_3314:int;
      
      private var _SafeStr_3430:int;
      
      private var _SafeStr_2839:_SafeCls_2120;
      
      private var _SafeStr_2852:_SafeCls_2120;
      
      private var _SafeStr_3525:Number;
      
      private var _SafeStr_2858:Number;
      
      private var _status:int;
      
      private var _SafeStr_2204:CollectibleItemClaim;
      
      private var _SafeStr_2212:CollectibleItemClaim;
      
      private var _SafeStr_2413:int;
      
      private var _SafeStr_2251:int = _SafeStr_2339;
      
      private var _SafeStr_2248:int = _SafeStr_2339;
      
      public function _SafeCls_2014(param1:IMessageDataWrapper)
      {
         super();
         var _loc6_:int = param1.readInteger();
         _items = [];
         _SafeStr_2413 = 0;
         var _loc3_:int = 0;
         while(0 < _loc6_)
         {
            var _loc2_:_SafeCls_2120 = new _SafeCls_2120(param1);
            _items.push(null);
            if(null.amount > 0)
            {
               _SafeStr_2413 += 1;
            }
            _loc3_++;
         }
         _SafeStr_2939 = param1.readString();
         _SafeStr_3408 = param1.readString();
         _SafeStr_3255 = param1.readInteger();
         _SafeStr_3314 = param1.readInteger();
         _SafeStr_3430 = param1.readInteger();
         var _loc4_:Boolean = param1.readBoolean();
         if(_loc4_)
         {
            _SafeStr_2839 = new _SafeCls_2120(param1);
         }
         var _loc5_:Boolean = param1.readBoolean();
         if(_loc5_)
         {
            _SafeStr_2852 = new _SafeCls_2120(param1);
         }
         _SafeStr_3525 = param1.readLong();
         _SafeStr_2858 = param1.readLong();
         _status = param1.readShort();
         if(_loc4_)
         {
            _SafeStr_2204 = new CollectibleItemClaim(param1);
         }
         if(_loc5_)
         {
            _SafeStr_2212 = new CollectibleItemClaim(param1);
         }
      }
      
      public function get items() : Array
      {
         return _items;
      }
      
      public function get collectionId() : String
      {
         return _SafeStr_2939;
      }
      
      public function get collectionName() : String
      {
         return _SafeStr_3408;
      }
      
      public function get collectionScore() : int
      {
         return _SafeStr_3255;
      }
      
      public function get collectionTotalScore() : int
      {
         return _SafeStr_3314;
      }
      
      public function get collectionBoostScore() : int
      {
         return _SafeStr_3430;
      }
      
      public function get bonusItem() : _SafeCls_2120
      {
         return _SafeStr_2839;
      }
      
      public function get rewardItem() : _SafeCls_2120
      {
         return _SafeStr_2852;
      }
      
      public function get releasedTime() : Number
      {
         return _SafeStr_3525;
      }
      
      public function get snapshotTime() : Number
      {
         return _SafeStr_2858;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get bonusItemClaim() : CollectibleItemClaim
      {
         return _SafeStr_2204;
      }
      
      public function get rewardItemClaim() : CollectibleItemClaim
      {
         return _SafeStr_2212;
      }
      
      public function get collectedItemCount() : int
      {
         return _SafeStr_2413;
      }
      
      public function get totalItemCount() : int
      {
         return _items.length;
      }
      
      public function get progressPercentage() : int
      {
         return collectedItemCount * 100 / totalItemCount;
      }
      
      public function get claimingBonusStatus() : int
      {
         return _SafeStr_2251;
      }
      
      public function get claimingRewardStatus() : int
      {
         return _SafeStr_2248;
      }
      
      public function claimRewardAwaiting() : void
      {
         _SafeStr_2248 = _SafeStr_3168;
      }
      
      public function claimBonusAwaiting() : void
      {
         _SafeStr_2251 = _SafeStr_3168;
      }
      
      public function claimRewardFinished(param1:Boolean) : void
      {
         _SafeStr_2248 = _SafeStr_2339;
         if(param1)
         {
            rewardItemClaim.claimedAmount += 1;
         }
      }
      
      public function claimBonusFinished(param1:Boolean) : void
      {
         _SafeStr_2251 = _SafeStr_2339;
         if(param1)
         {
            bonusItemClaim.claimedAmount += 1;
         }
      }
      
      public function get hasRewardItem() : Boolean
      {
         return _SafeStr_2852 != null;
      }
      
      public function get hasBonusItem() : Boolean
      {
         return _SafeStr_2839 != null;
      }
      
      public function get rewardClaimed() : Boolean
      {
         return hasRewardItem && _SafeStr_2212 != null && (_SafeStr_2212.claimedAmount > 0 && _SafeStr_2212.claimedAmount >= _SafeStr_2212.claimLimit || _SafeStr_2248 == _SafeCls_2014._SafeStr_3168);
      }
      
      public function get bonusClaimed() : Boolean
      {
         return hasBonusItem && _SafeStr_2204 != null && (_SafeStr_2204.claimedAmount > 0 && _SafeStr_2204.claimedAmount >= _SafeStr_2204.claimLimit || _SafeStr_2251 != _SafeCls_2014._SafeStr_2339);
      }
      
      public function get canClaimReward() : Boolean
      {
         return hasRewardItem && _SafeStr_2212 != null && _SafeStr_2212.status == CollectibleItemClaim._SafeStr_3759 && !rewardClaimed && _SafeStr_2212.claimedAmount < _SafeStr_2212.claimLimit && _SafeStr_2248 == _SafeCls_2014._SafeStr_2339;
      }
      
      public function get canClaimBonus() : Boolean
      {
         return hasBonusItem && _SafeStr_2204 != null && _SafeStr_2204.status == CollectibleItemClaim._SafeStr_3759 && !bonusClaimed && _SafeStr_2204.claimedAmount < _SafeStr_2204.claimLimit && _SafeStr_2251 == _SafeCls_2014._SafeStr_2339;
      }
      
      public function isBonusSnapshotPassed() : Boolean
      {
         return _SafeStr_2858 < new Date().time;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2014 = "_-DT"
 * @identifier _SafeCls_2120 = "_-o1z"
 * @identifier _SafeStr_2204 = "_-3W"
 * @identifier _SafeStr_2212 = "_-I2q"
 * @identifier _SafeStr_2248 = "_-d1N"
 * @identifier _SafeStr_2251 = "_-GI"
 * @identifier _SafeStr_2339 = "_-L2j"
 * @identifier _SafeStr_2413 = "_-h1i"
 * @identifier _SafeStr_2839 = "_-c1P"
 * @identifier _SafeStr_2852 = "_-E1D"
 * @identifier _SafeStr_2858 = "_-wX"
 * @identifier _SafeStr_2939 = "_-Qg"
 * @identifier _SafeStr_3168 = "_-D2g"
 * @identifier _SafeStr_3255 = "_-5P"
 * @identifier _SafeStr_3314 = "_-R1J"
 * @identifier _SafeStr_3408 = "_-3e"
 * @identifier _SafeStr_3430 = "_-A1m"
 * @identifier _SafeStr_3525 = "_-OX"
 * @identifier _SafeStr_3759 = "_-pZ"
 * @identifier _SafeStr_4025 = "_-yM"
 * @identifier _SafeStr_4158 = "_-V16"
 * @identifier _SafeStr_4246 = "_-Ke"
 */
