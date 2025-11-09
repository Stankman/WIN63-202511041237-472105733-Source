package com.sulake.habbo.avatar
{
   import _SafePkg_283._SafeCls_471;
   import _SafePkg_283._SafeCls_461;
   import _SafePkg_283._SafeCls_909;
   import _SafePkg_336._SafeCls_335;
   import _SafePkg_336._SafeCls_1328;
   import _SafePkg_336._SafeCls_455;
   import _SafePkg_336._SafeCls_353;
   import _SafePkg_1416._SafeCls_1420;
   import _SafePkg_164._SafeCls_192;
   import _SafePkg_348._SafeCls_347;
   import _SafePkg_348._SafeCls_696;
   import _SafePkg_348._SafeCls_991;
   import _SafePkg_179._SafeCls_1120;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.avatar.view.AvatarEditorNameChangeView;
   import com.sulake.habbo.communication._SafeCls_59;
   
   public class AvatarEditorMessageHandler
   {
      
      private var _communication:_SafeCls_59;
      
      private var _SafeStr_2452:HabboAvatarEditorManager;
      
      public function AvatarEditorMessageHandler(param1:HabboAvatarEditorManager, param2:_SafeCls_59)
      {
         super();
         _SafeStr_2452 = param1;
         _communication = param2;
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1328(onAvatarEffectActivated));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_335(onAvatarEffectSelected));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_909(onCheckUserNameResult));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1120(onRoomAvatarEffects));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_461(onWardrobe));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_353(onAvatarEffectAdded));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_192(onUserRights));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_455(onAvatarEffectExpired));
      }
      
      public function dispose() : void
      {
         _communication = null;
         _SafeStr_2452 = null;
      }
      
      public function saveWardrobeOutfit(param1:int, param2:IOutfit) : void
      {
         if(_communication == null)
         {
            return;
         }
         var _loc3_:_SafeCls_696 = new _SafeCls_696(param1,param2.figure,param2.gender);
         _communication.connection.send(_loc3_);
         _loc3_.dispose();
         _loc3_ = null;
      }
      
      public function checkName(param1:String) : void
      {
         if(_communication == null)
         {
            return;
         }
         _communication.connection.send(new _SafeCls_347(param1));
      }
      
      private function onCheckUserNameResult(param1:_SafeCls_909) : void
      {
         if(param1 == null || !_SafeStr_2452)
         {
            return;
         }
         var _loc3_:HabboAvatarEditor = _SafeStr_2452.getEditor(0);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:AvatarEditorNameChangeView = _loc3_.view.avatarEditorNameChangeView;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1420 = param1.getParser();
         if(_loc4_.resultCode == _SafeCls_471._SafeStr_3827)
         {
            _loc2_.checkedName = _loc4_.name;
         }
         else
         {
            _loc2_.setNameNotAvailableView(_loc4_.resultCode,_loc4_.name,_loc4_.nameSuggestions);
         }
      }
      
      public function getWardrobe() : void
      {
         if(_communication == null)
         {
            return;
         }
         var _loc1_:_SafeCls_991 = new _SafeCls_991();
         _communication.connection.send(_loc1_);
         _loc1_.dispose();
         _loc1_ = null;
      }
      
      private function onWardrobe(param1:_SafeCls_461) : void
      {
         if(param1 == null || !_SafeStr_2452)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_2452.getEditor(0);
         if(_loc2_)
         {
            _loc2_.wardrobe.updateSlots(param1.state,param1.outfits);
         }
      }
      
      private function onUserRights(param1:_SafeCls_192) : void
      {
         if(param1 == null || !_SafeStr_2452)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_2452.getEditor(0);
         if(_loc2_)
         {
            _loc2_.clubMemberLevel = param1.clubLevel != 0 ? 2 : 0;
            _loc2_.update();
         }
      }
      
      private function onAvatarEffectAdded(param1:IMessageEvent) : void
      {
         if(param1 == null || !_SafeStr_2452)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_2452.getEditor(0);
         if(_loc2_)
         {
            _loc2_.effects.reset();
         }
      }
      
      private function onAvatarEffectActivated(param1:_SafeCls_1328) : void
      {
         if(param1 == null || !_SafeStr_2452)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_2452.getEditor(0);
         if(_loc2_)
         {
            _loc2_.effects.reset();
            _loc2_.figureData.avatarEffectType = param1.getParser().type;
            _loc2_.figureData.updateView();
         }
      }
      
      private function onAvatarEffectExpired(param1:_SafeCls_455) : void
      {
         var _loc3_:int = 0;
         if(param1 == null || !_SafeStr_2452)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_2452.getEditor(0);
         if(_loc2_)
         {
            _loc2_.effects.reset();
            _loc3_ = param1.getParser().type;
            if(_loc2_.figureData.avatarEffectType == _loc3_)
            {
               _loc2_.figureData.avatarEffectType = -1;
               _loc2_.figureData.updateView();
            }
         }
      }
      
      private function onRoomAvatarEffects(param1:_SafeCls_1120) : void
      {
         if(param1 == null || !_SafeStr_2452)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_2452.getEditor(0);
         if(_loc2_ && _SafeStr_2452.roomDesktop != null && param1.getParser().userId == _SafeStr_2452.roomDesktop.roomSession.ownUserRoomId)
         {
            _loc2_.figureData.avatarEffectType = param1.getParser().effectId;
            _loc2_.figureData.updateView();
         }
      }
      
      private function onAvatarEffectSelected(param1:_SafeCls_455) : void
      {
         if(param1 == null || !_SafeStr_2452)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_2452.getEditor(0);
         if(_loc2_)
         {
            _loc2_.figureData.avatarEffectType = param1.getParser().type;
            _loc2_.figureData.updateView();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_192 = "_-b16"
 * @identifier _SafeCls_335 = "_-R14"
 * @identifier _SafeCls_347 = "_-20"
 * @identifier _SafeCls_353 = "_-ny"
 * @identifier _SafeCls_455 = "_-kF"
 * @identifier _SafeCls_461 = "_-Y3"
 * @identifier _SafeCls_471 = "_-02E"
 * @identifier _SafeCls_696 = "_-R1S"
 * @identifier _SafeCls_909 = "_-a1M"
 * @identifier _SafeCls_991 = "_-c1E"
 * @identifier _SafeCls_1120 = "_-H1v"
 * @identifier _SafeCls_1328 = "_-dL"
 * @identifier _SafeCls_1420 = "_-U1P"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_179 = "_-qu"
 * @identifier _SafePkg_283 = "_-E2l"
 * @identifier _SafePkg_336 = "_-EM"
 * @identifier _SafePkg_348 = "_-b1O"
 * @identifier _SafePkg_1416 = "_-Kn"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_3827 = "_-cf"
 */
