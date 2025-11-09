package com.sulake.habbo.avatar.nft
{
   import _SafePkg_1494.NftWardrobeItem;
   import _SafePkg_345._SafeCls_344;
   import _SafePkg_433.GetUserNftWardrobeMessageComposer;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   import com.sulake.habbo.avatar.wardrobe.NftOutfit;
   
   public class NftAvatarsModel extends CategoryBaseModel implements _SafeCls_6181
   {
      
      private var _nftAvatars:Array;
      
      private var _SafeStr_8216:_SafeCls_344;
      
      private var _SafeStr_9917:NftWardrobeParamView;
      
      private var _SafeStr_8510:NftOutfit;
      
      public function NftAvatarsModel(param1:HabboAvatarEditor)
      {
         super(param1);
         _nftAvatars = [];
         requestNftAvatars(param1);
      }
      
      private function requestNftAvatars(param1:HabboAvatarEditor) : void
      {
         if(param1.manager.communication)
         {
            _SafeStr_8216 = new _SafeCls_344(onUserNftWardrobeMessage);
            param1.manager.communication.addHabboConnectionMessageEvent(_SafeStr_8216);
            param1.manager.communication.connection.send(new GetUserNftWardrobeMessageComposer());
         }
      }
      
      private function onUserNftWardrobeMessage(param1:_SafeCls_344) : void
      {
         for each(var _loc2_ in param1.getParser().nftAvatars)
         {
            _nftAvatars.push(new NftOutfit(_SafeStr_2452,_loc2_.id,_loc2_.figureString,_loc2_.gender,_loc2_.tokenId,_loc2_.contractKey));
         }
      }
      
      override public function dispose() : void
      {
         if(controller && _SafeStr_8216)
         {
            controller.manager.communication.removeHabboConnectionMessageEvent(_SafeStr_8216);
            _SafeStr_8216 = null;
         }
         _nftAvatars = null;
         super.dispose();
      }
      
      override protected function init() : void
      {
         if(!_SafeStr_6543)
         {
            _SafeStr_6543 = new NftAvatarsView(this);
            _SafeStr_9917 = new NftWardrobeParamView(this);
         }
         _SafeStr_6543.init();
         _SafeStr_4000 = true;
      }
      
      public function selectNftAvatar(param1:int) : void
      {
         var _loc2_:NftOutfit = _nftAvatars[param1];
         if(_loc2_ != null)
         {
            if(_loc2_.figure == "")
            {
               return;
            }
            _SafeStr_2452.setNftOutfit(_loc2_);
            _SafeStr_2452.loadAvatarInEditor(_loc2_.figure,_loc2_.gender,_SafeStr_2452.clubMemberLevel);
         }
         if(_SafeStr_8510 != null)
         {
            _SafeStr_8510.view.toggleActive(false);
         }
         _SafeStr_8510 = _loc2_;
         if(_SafeStr_8510 != null)
         {
            _SafeStr_8510.view.toggleActive(true);
         }
         _SafeStr_9917.updateView(_loc2_);
      }
      
      public function getNftAvatarByTokenId(param1:String) : NftOutfit
      {
         var _loc3_:* = 0;
         var _loc2_:NftOutfit = null;
         _loc3_ = 0;
         while(_loc3_ < _nftAvatars.length)
         {
            _loc2_ = _nftAvatars[_loc3_];
            if(_loc2_.tokenId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get nftAvatars() : Array
      {
         return _nftAvatars;
      }
      
      override public function switchCategory(param1:String = "") : void
      {
      }
      
      override public function getCategoryData(param1:String) : CategoryData
      {
         return null;
      }
      
      override public function selectPart(param1:String, param2:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_344 = "_-4E"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafePkg_345 = "_-I21"
 * @identifier _SafePkg_433 = "_-qy"
 * @identifier _SafePkg_1494 = "_-31i"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8216 = "_-K2Z"
 * @identifier _SafeStr_8510 = "_-bz"
 * @identifier _SafeStr_9917 = "_-u1t"
 */
