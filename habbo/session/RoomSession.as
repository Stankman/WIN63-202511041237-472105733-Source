package com.sulake.habbo.session
{
   import _SafePkg_230._SafeCls_423;
   import _SafePkg_230._SafeCls_942;
   import _SafePkg_230._SafeCls_229;
   import _SafePkg_432._SafeCls_1021;
   import _SafePkg_243._SafeCls_1089;
   import _SafePkg_184._SafeCls_1238;
   import _SafePkg_184._SafeCls_1159;
   import _SafePkg_184._SafeCls_678;
   import _SafePkg_184._SafeCls_672;
   import _SafePkg_184._SafeCls_567;
   import _SafePkg_184._SafeCls_273;
   import _SafePkg_184._SafeCls_1258;
   import _SafePkg_184._SafeCls_761;
   import _SafePkg_184._SafeCls_196;
   import _SafePkg_184._SafeCls_185;
   import _SafePkg_211._SafeCls_526;
   import _SafePkg_211._SafeCls_981;
   import _SafePkg_211._SafeCls_960;
   import _SafePkg_211._SafeCls_1273;
   import _SafePkg_211._SafeCls_740;
   import _SafePkg_211._SafeCls_841;
   import _SafePkg_506._SafeCls_1145;
   import _SafePkg_506._SafeCls_505;
   import _SafePkg_213._SafeCls_453;
   import _SafePkg_213._SafeCls_212;
   import _SafePkg_213._SafeCls_1177;
   import _SafePkg_447._SafeCls_2055;
   import _SafePkg_338._SafeCls_711;
   import _SafePkg_338._SafeCls_831;
   import _SafePkg_338._SafeCls_765;
   import _SafePkg_338._SafeCls_643;
   import _SafePkg_338._SafeCls_1251;
   import _SafePkg_338._SafeCls_337;
   import _SafePkg_338._SafeCls_468;
   import _SafePkg_338._SafeCls_691;
   import _SafePkg_291.Game2GameChatMessageComposer;
   import _SafePkg_877._SafeCls_1042;
   import _SafePkg_877._SafeCls_1033;
   import _SafePkg_877._SafeCls_876;
   import _SafePkg_877._SafeCls_1197;
   import _SafePkg_877._SafeCls_1011;
   import _SafePkg_250._SafeCls_1264;
   import _SafePkg_250._SafeCls_1126;
   import _SafePkg_250._SafeCls_751;
   import _SafePkg_250._SafeCls_925;
   import _SafePkg_250._SafeCls_908;
   import _SafePkg_296._SafeCls_1158;
   import _SafePkg_275._SafeCls_999;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import flash.utils.getTimer;
   
   public class RoomSession implements IRoomSession
   {
      
      private const CHAT_LAG_WARNING_LIMIT:int = 2500;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_2585:int = 0;
      
      private var _SafeStr_3203:String = "";
      
      private var _SafeStr_9783:Boolean = false;
      
      private var _SafeStr_9658:String = "";
      
      private var _SafeStr_7376:IMessageComposer = null;
      
      private var _SafeStr_2288:String = "RSE_CREATED";
      
      private var _SafeStr_7752:UserDataManager;
      
      private var _SafeStr_9604:int = -1;
      
      private var _SafeStr_8571:Boolean = false;
      
      private var _SafeStr_3783:int = 0;
      
      private var _SafeStr_2554:Boolean = false;
      
      private var _SafeStr_2935:int = 0;
      
      private var _isGuildRoom:Boolean = false;
      
      private var _SafeStr_8876:Boolean = false;
      
      private var _SafeStr_10007:Boolean = false;
      
      private var _SafeStr_2990:int;
      
      private var _SafeStr_7800:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_3317:int = 0;
      
      private var _habboTracking:_SafeCls_4304 = null;
      
      private var _SafeStr_9951:Boolean = false;
      
      private var _SafeStr_9312:Boolean = false;
      
      private var _SafeStr_10042:Boolean = false;
      
      private var _SafeStr_2595:_SafeCls_2055 = null;
      
      public function RoomSession()
      {
         super();
         _SafeStr_7752 = new UserDataManager();
      }
      
      public function set connection(param1:IConnection) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_2139 = param1;
         if(_SafeStr_7752 != null)
         {
            _SafeStr_7752.connection = param1;
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_2139 = null;
         if(_SafeStr_7752 != null)
         {
            _SafeStr_7752.dispose();
            _SafeStr_7752 = null;
         }
         if(_SafeStr_7800 != null)
         {
            _SafeStr_7800.dispose();
            _SafeStr_7800 = null;
         }
         if(_SafeStr_7376)
         {
            _SafeStr_7376.dispose();
            _SafeStr_7376 = null;
         }
         if(_SafeStr_2595 != null)
         {
            _SafeStr_2595 = null;
         }
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function set roomId(param1:int) : void
      {
         _SafeStr_2585 = param1;
      }
      
      public function get roomPassword() : String
      {
         return _SafeStr_3203;
      }
      
      public function set roomPassword(param1:String) : void
      {
         _SafeStr_3203 = param1;
      }
      
      public function get roomResources() : String
      {
         return _SafeStr_9658;
      }
      
      public function set roomResources(param1:String) : void
      {
         _SafeStr_9658 = param1;
      }
      
      public function get openConnectionComposer() : IMessageComposer
      {
         return _SafeStr_7376;
      }
      
      public function set openConnectionComposer(param1:IMessageComposer) : void
      {
         _SafeStr_7376 = param1;
      }
      
      public function get state() : String
      {
         return _SafeStr_2288;
      }
      
      public function get habboTracking() : _SafeCls_4304
      {
         return _habboTracking;
      }
      
      public function set habboTracking(param1:_SafeCls_4304) : void
      {
         _habboTracking = param1;
      }
      
      public function get isGameSession() : Boolean
      {
         return _SafeStr_9312;
      }
      
      public function set isGameSession(param1:Boolean) : void
      {
         _SafeStr_9312 = param1;
      }
      
      public function get roomModerationSettings() : _SafeCls_2055
      {
         return _SafeStr_2595;
      }
      
      public function set roomModerationSettings(param1:_SafeCls_2055) : void
      {
         _SafeStr_2595 = param1;
      }
      
      public function get playTestMode() : Boolean
      {
         return _SafeStr_2554;
      }
      
      public function set playTestMode(param1:Boolean) : void
      {
         _SafeStr_2554 = param1;
      }
      
      public function trackEventLogOncePerSession(param1:String, param2:String, param3:String) : void
      {
         _habboTracking.trackEventLogOncePerSession(param1,param2,param3);
      }
      
      public function start() : Boolean
      {
         if(_SafeStr_2288 == "RSE_CREATED" && _SafeStr_2139 != null)
         {
            _SafeStr_2288 = "RSE_STARTED";
            if(!_SafeStr_9783)
            {
               if(_SafeStr_7376)
               {
                  return sendPredefinedOpenConnection();
               }
               return sendOpenFlatConnectionMessage();
            }
            return true;
         }
         return false;
      }
      
      public function reset(param1:int) : void
      {
         if(param1 != _SafeStr_2585)
         {
            _SafeStr_2585 = param1;
            _SafeStr_8571 = false;
            _SafeStr_3783 = 0;
            _SafeStr_2935 = 0;
            _SafeStr_8876 = false;
         }
      }
      
      private function sendOpenFlatConnectionMessage() : Boolean
      {
         if(_SafeStr_2139 == null)
         {
            return false;
         }
         _SafeStr_2139.send(new _SafeCls_1177(_SafeStr_2585,_SafeStr_3203));
         return true;
      }
      
      private function sendPredefinedOpenConnection() : Boolean
      {
         if(_SafeStr_2139 == null)
         {
            return false;
         }
         _SafeStr_2139.send(_SafeStr_7376);
         _SafeStr_7376 = null;
         return true;
      }
      
      public function sendChatMessage(param1:String, param2:int = 0) : void
      {
         if(_SafeStr_9312)
         {
            _SafeStr_2139.send(new Game2GameChatMessageComposer(param1));
         }
         else
         {
            param1 = param1.replace(/&#[0-9]+;/g,"");
            _SafeStr_2139.send(new _SafeCls_876(param1,param2,_SafeStr_3317));
            _SafeStr_7800.add(_SafeStr_3317,getTimer());
            _SafeStr_3317 = _SafeStr_3317 + 1;
         }
      }
      
      public function sendChangeMottoMessage(param1:String) : void
      {
         _SafeStr_2139.send(new _SafeCls_925(param1));
      }
      
      public function receivedChatWithTrackingId(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = _SafeStr_7800.remove(param1);
         if(_loc2_ != null)
         {
            _loc3_ = getTimer();
            if(_loc3_ - int(_loc2_) > 2500)
            {
               if(_habboTracking != null)
               {
                  _habboTracking.chatLagDetected(_loc3_);
               }
            }
         }
      }
      
      public function sendShoutMessage(param1:String, param2:int = 0) : void
      {
         _SafeStr_2139.send(new _SafeCls_1011(param1,param2));
      }
      
      public function sendWhisperMessage(param1:String, param2:String, param3:int = 0) : void
      {
         _SafeStr_2139.send(new _SafeCls_1042(param1,param2,param3));
      }
      
      public function sendChatTypingMessage(param1:Boolean) : void
      {
         if(param1)
         {
            _SafeStr_2139.send(new _SafeCls_1197());
         }
         else
         {
            _SafeStr_2139.send(new _SafeCls_1033());
         }
      }
      
      public function sendAvatarExpressionMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1264(param1));
      }
      
      public function sendSignMessage(param1:int) : void
      {
         if(param1 >= 0 && param1 <= 17)
         {
            _SafeStr_2139.send(new _SafeCls_751(param1));
         }
      }
      
      public function sendDanceMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_908(param1));
      }
      
      public function sendChangePostureMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1126(param1));
      }
      
      public function sendCreditFurniRedeemMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1273(param1));
      }
      
      public function sendPresentOpenMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_960(param1));
      }
      
      public function sendOpenPetPackageMessage(param1:int, param2:String) : void
      {
         _SafeStr_2139.send(new _SafeCls_526(param1,param2));
      }
      
      public function sendRoomDimmerGetPresetsMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_841(param1));
      }
      
      public function sendRoomDimmerSavePresetMessage(param1:int, param2:int, param3:uint, param4:int, param5:Boolean, param6:int) : void
      {
         var _loc7_:String = "000000" + param3.toString(16).toUpperCase();
         var _loc8_:String = "#" + _loc7_.substr(_loc7_.length - 6);
         _SafeStr_2139.send(new _SafeCls_981(param1,param2,_loc8_,param4,param5,param6));
      }
      
      public function sendRoomDimmerChangeStateMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_740(param1));
      }
      
      public function sendConversionPoint(param1:String, param2:String, param3:String, param4:String = null, param5:int = 0) : void
      {
         _SafeStr_2139.send(new _SafeCls_1158(param1,param2,param3,param4,param5));
      }
      
      public function sendPollStartMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_423(param1));
      }
      
      public function sendPollRejectMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_942(param1));
      }
      
      public function sendPollAnswerMessage(param1:int, param2:int, param3:Array) : void
      {
         _SafeStr_2139.send(new _SafeCls_229(param1,param2,param3));
      }
      
      public function sendPeerUsersClassificationMessage(param1:String) : void
      {
         _SafeStr_2139.send(new _SafeCls_1145(param1));
      }
      
      public function sendRoomUsersClassificationMessage(param1:String) : void
      {
         _SafeStr_2139.send(new _SafeCls_505(param1));
      }
      
      public function sendVisitFlatMessage(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1177(param1));
      }
      
      public function sendVisitUserMessage(param1:String) : void
      {
         _SafeStr_2139.send(new _SafeCls_1089(param1));
      }
      
      public function ambassadorAlert(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_643(param1));
      }
      
      public function kickUser(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1251(param1));
      }
      
      public function banUserWithDuration(param1:int, param2:String) : void
      {
         _SafeStr_2139.send(new _SafeCls_831(param1,param2,roomId));
      }
      
      public function muteUser(param1:int, param2:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_337(param1,param2,roomId));
      }
      
      public function unmuteUser(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_691(param1,roomId));
      }
      
      public function assignRights(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_765(param1));
      }
      
      public function removeRights(param1:int) : void
      {
         var _loc3_:Array = [];
         _loc3_.push(param1);
         var _loc2_:_SafeCls_711 = new _SafeCls_711(_loc3_);
         _SafeStr_2139.send(_loc2_);
      }
      
      public function letUserIn(param1:String, param2:Boolean) : void
      {
         _SafeStr_2139.send(new _SafeCls_468(param1,param2));
      }
      
      public function pickUpPet(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_196(param1));
      }
      
      public function mountPet(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1258(param1,true));
      }
      
      public function togglePetRidingPermission(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1238(param1));
      }
      
      public function togglePetBreedingPermission(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_567(param1));
      }
      
      public function dismountPet(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1258(param1,false));
      }
      
      public function removeSaddleFromPet(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_678(param1));
      }
      
      public function harvestPet(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_185(param1));
      }
      
      public function compostPlant(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_273(param1));
      }
      
      public function requestPetCommands(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1159(param1));
      }
      
      public function useProductForPet(param1:int, param2:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_1021(param1,param2));
      }
      
      public function plantSeed(param1:int) : void
      {
         _SafeStr_2139.send(new _SafeCls_761(param1));
      }
      
      public function sendScriptProceed() : void
      {
         _SafeStr_2139.send(new _SafeCls_999());
      }
      
      public function quit() : void
      {
         if(_SafeStr_2139 != null)
         {
            _SafeStr_2139.send(new _SafeCls_453());
         }
      }
      
      public function changeQueue(param1:int) : void
      {
         if(_SafeStr_2139 == null)
         {
            return;
         }
         _SafeStr_2139.send(new _SafeCls_212(param1));
      }
      
      public function sendUpdateClothingChangeFurniture(param1:int, param2:String, param3:String) : void
      {
         if(_SafeStr_2139 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_672 = new _SafeCls_672(param1,param2,param3);
         _SafeStr_2139.send(_loc4_);
         _loc4_.dispose();
         _loc4_ = null;
      }
      
      public function get userDataManager() : _SafeCls_6149
      {
         return _SafeStr_7752 as _SafeCls_6149;
      }
      
      public function get ownUserRoomId() : int
      {
         return _SafeStr_9604;
      }
      
      public function set ownUserRoomId(param1:int) : void
      {
         _SafeStr_9604 = param1;
      }
      
      public function set isRoomOwner(param1:Boolean) : void
      {
         _SafeStr_8571 = param1;
      }
      
      public function get isRoomOwner() : Boolean
      {
         return _SafeStr_8571;
      }
      
      public function set roomControllerLevel(param1:int) : void
      {
         if(param1 >= 0 && param1 <= 5)
         {
            _SafeStr_3783 = param1;
         }
         else
         {
            _SafeCls_48.log("Invalid roomControllerLevel " + param1 + ", setting to ROOM_CONTROL_LEVEL_NONE instead");
            _SafeStr_3783 = 0;
         }
      }
      
      public function get roomControllerLevel() : int
      {
         if(_SafeStr_2554)
         {
            return 0;
         }
         return _SafeStr_3783;
      }
      
      public function get tradeMode() : int
      {
         return _SafeStr_2935;
      }
      
      public function get isPrivateRoom() : Boolean
      {
         return true;
      }
      
      public function set tradeMode(param1:int) : void
      {
         _SafeStr_2935 = param1;
      }
      
      public function get isGuildRoom() : Boolean
      {
         return _isGuildRoom;
      }
      
      public function set isGuildRoom(param1:Boolean) : void
      {
         _isGuildRoom = param1;
      }
      
      public function get isNoobRoom() : Boolean
      {
         return _SafeStr_2990 == 4;
      }
      
      public function set doorMode(param1:int) : void
      {
         _SafeStr_2990 = param1;
      }
      
      public function get isSpectatorMode() : Boolean
      {
         return _SafeStr_8876;
      }
      
      public function set isSpectatorMode(param1:Boolean) : void
      {
         _SafeStr_8876 = param1;
      }
      
      public function get arePetsAllowed() : Boolean
      {
         return _SafeStr_10007;
      }
      
      public function set arePetsAllowed(param1:Boolean) : void
      {
         _SafeStr_10007 = param1;
      }
      
      public function get areBotsAllowed() : Boolean
      {
         return _SafeStr_8571;
      }
      
      public function get isUserDecorating() : Boolean
      {
         return _SafeStr_9951;
      }
      
      public function set isUserDecorating(param1:Boolean) : void
      {
         _SafeStr_9951 = param1;
      }
      
      public function get isNuxNotComplete() : Boolean
      {
         return _SafeStr_10042;
      }
      
      public function set isNuxNotComplete(param1:Boolean) : void
      {
         _SafeStr_10042 = param1;
      }
      
      public function set skipOpc(param1:Boolean) : void
      {
         _SafeStr_9783 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_185 = "_-wF"
 * @identifier _SafeCls_196 = "_-w1y"
 * @identifier _SafeCls_212 = "_-R1M"
 * @identifier _SafeCls_229 = "_-u0"
 * @identifier _SafeCls_273 = "_-J2y"
 * @identifier _SafeCls_337 = "_-Tg"
 * @identifier _SafeCls_423 = "_-Nn"
 * @identifier _SafeCls_453 = "_-Op"
 * @identifier _SafeCls_468 = "_-kD"
 * @identifier _SafeCls_505 = "_-l1D"
 * @identifier _SafeCls_526 = "_-Al"
 * @identifier _SafeCls_567 = "_-J29"
 * @identifier _SafeCls_643 = "_-Hj"
 * @identifier _SafeCls_672 = "_-I2Z"
 * @identifier _SafeCls_678 = "_-G2e"
 * @identifier _SafeCls_691 = "_-w1w"
 * @identifier _SafeCls_711 = "_-52b"
 * @identifier _SafeCls_740 = "_-l1u"
 * @identifier _SafeCls_751 = "_-hR"
 * @identifier _SafeCls_761 = "_-ky"
 * @identifier _SafeCls_765 = "_-CV"
 * @identifier _SafeCls_831 = "_-81H"
 * @identifier _SafeCls_841 = "_-mB"
 * @identifier _SafeCls_876 = "_-V4"
 * @identifier _SafeCls_908 = "_-s1t"
 * @identifier _SafeCls_925 = "_-p1O"
 * @identifier _SafeCls_942 = "_-Y5"
 * @identifier _SafeCls_960 = "_-R1P"
 * @identifier _SafeCls_981 = "_-C1K"
 * @identifier _SafeCls_999 = "_-f1b"
 * @identifier _SafeCls_1011 = "_-s1I"
 * @identifier _SafeCls_1021 = "_-qU"
 * @identifier _SafeCls_1033 = "_-P10"
 * @identifier _SafeCls_1042 = "_-D1D"
 * @identifier _SafeCls_1089 = "_-J1g"
 * @identifier _SafeCls_1126 = "_-P1l"
 * @identifier _SafeCls_1145 = "_-NB"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1159 = "_-B1p"
 * @identifier _SafeCls_1177 = "_-S18"
 * @identifier _SafeCls_1197 = "_-b6"
 * @identifier _SafeCls_1238 = "_-5b"
 * @identifier _SafeCls_1251 = "_-O20"
 * @identifier _SafeCls_1258 = "_-VE"
 * @identifier _SafeCls_1264 = "_-3l"
 * @identifier _SafeCls_1273 = "_-l15"
 * @identifier _SafeCls_2055 = "_-B1M"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_6149 = "_-K1Y"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafePkg_213 = "_-WL"
 * @identifier _SafePkg_230 = "_-014"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafePkg_250 = "_-u1l"
 * @identifier _SafePkg_275 = "_-yx"
 * @identifier _SafePkg_291 = "_-nj"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_338 = "_-j1y"
 * @identifier _SafePkg_432 = "_-318"
 * @identifier _SafePkg_447 = "_-e19"
 * @identifier _SafePkg_506 = "_-RI"
 * @identifier _SafePkg_877 = "_-qg"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2554 = "_-42G"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2595 = "_-Rt"
 * @identifier _SafeStr_2935 = "_-G1d"
 * @identifier _SafeStr_2990 = "_-ov"
 * @identifier _SafeStr_3203 = "_-Z1"
 * @identifier _SafeStr_3317 = "_-H1c"
 * @identifier _SafeStr_3783 = "_-T1S"
 * @identifier _SafeStr_7376 = "_-vO"
 * @identifier _SafeStr_7752 = "_-hv"
 * @identifier _SafeStr_7800 = "_-Zi"
 * @identifier _SafeStr_8571 = "_-g2"
 * @identifier _SafeStr_8876 = "_-7N"
 * @identifier _SafeStr_9312 = "_-H1m"
 * @identifier _SafeStr_9604 = "_-gd"
 * @identifier _SafeStr_9658 = "_-An"
 * @identifier _SafeStr_9783 = "_-920"
 * @identifier _SafeStr_9951 = "_-k13"
 * @identifier _SafeStr_10007 = "_-C2b"
 * @identifier _SafeStr_10042 = "_-T1e"
 */
