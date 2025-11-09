package com.sulake.habbo.avatar
{
   import _SafePkg_345._SafeCls_1160;
   import _SafePkg_852._SafeCls_851;
   import _SafePkg_433.SaveUserNftWardrobeMessageComposer;
   import _SafePkg_433._SafeCls_948;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.habbo.avatar.common.AvatarEditorGridColorItem;
   import com.sulake.habbo.avatar.common.AvatarEditorGridPartItem;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common.ISideContentModel;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   import com.sulake.habbo.avatar.effects.EffectsModel;
   import com.sulake.habbo.avatar.events.AvatarUpdateEvent;
   import com.sulake.habbo.avatar.figuredata.FigureData;
   import com.sulake.habbo.avatar.generic.BodyModel;
   import com.sulake.habbo.avatar.head.HeadModel;
   import com.sulake.habbo.avatar.hotlooks.HotLooksModel;
   import com.sulake.habbo.avatar.legs.LegsModel;
   import com.sulake.habbo.avatar.nft.NftAvatarsModel;
   import com.sulake.habbo.avatar.structure._SafeCls_5976;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import com.sulake.habbo.avatar.structure.figure.ISetType;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_6065;
   import com.sulake.habbo.avatar.torso.TorsoModel;
   import com.sulake.habbo.avatar.wardrobe.NftOutfit;
   import com.sulake.habbo.avatar.wardrobe.WardrobeModel;
   import flash.display.BitmapData;
   import flash.utils.Dictionary;
   
   public class HabboAvatarEditor
   {
      
      public static const DEFAULT_MALE_FIGURE:String = "hr-100.hd-180-7.ch-215-66.lg-270-79.sh-305-62.ha-1002-70.wa-2007";
      
      public static const DEFAULT_FEMALE_FIGURE:String = "hr-515-33.hd-600-1.ch-635-70.lg-716-66-62.sh-735-68";
      
      private static const MAX_COLOR_LAYERS:int = 2;
      
      private var _SafeStr_9218:uint;
      
      private var _SafeStr_2590:HabboAvatarEditorManager;
      
      private var _SafeStr_7891:_SafeCls_5976;
      
      private var _SafeStr_6543:AvatarEditorView;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_3507:_SafeCls_58;
      
      private var _SafeStr_7464:_SafeCls_58;
      
      private var _SafeStr_7454:Dictionary;
      
      private var _SafeStr_2253:String = "M";
      
      private var _figureString:String;
      
      private var _SafeStr_7785:_SafeCls_6088 = null;
      
      private var _SafeStr_9067:Boolean = false;
      
      private var _SafeStr_8867:Boolean = false;
      
      private var _SafeStr_7275:NftOutfit = null;
      
      private var _SafeStr_7906:int;
      
      private var _SafeStr_9518:Boolean = false;
      
      private var _SafeStr_8124:_SafeCls_1160;
      
      private var _SafeStr_3288:String;
      
      private var _SafeStr_9242:String = "hr-100.hd-180-7.ch-215-66.lg-270-79.sh-305-62.ha-1002-70.wa-2007";
      
      private var _SafeStr_9647:String = "M";
      
      private var _SafeStr_9463:String = "hr-100.hd-180-7.ch-215-66.lg-270-79.sh-305-62.ha-1002-70.wa-2007";
      
      private var _SafeStr_9563:String = "M";
      
      public function HabboAvatarEditor(param1:uint, param2:HabboAvatarEditorManager, param3:Boolean = false)
      {
         super();
         _SafeStr_9218 = param1;
         _SafeStr_2590 = param2;
         _SafeStr_7891 = _SafeStr_2590.avatarRenderManager.getFigureData();
         _SafeStr_9518 = param3;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8124 != null)
         {
            _SafeStr_2590.communication.removeHabboConnectionMessageEvent(_SafeStr_8124);
            _SafeStr_8124 = null;
         }
         if(_SafeStr_3507 != null)
         {
            for each(var _loc2_ in _SafeStr_3507)
            {
               _loc2_.dispose();
               _loc2_ = null;
            }
            _SafeStr_3507 = null;
         }
         if(_SafeStr_7464 != null)
         {
            for each(var _loc1_ in _SafeStr_7464)
            {
               _loc1_.dispose();
               _loc1_ = null;
            }
            _SafeStr_7464 = null;
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _SafeStr_7891 = null;
         _SafeStr_7454 = null;
         _SafeStr_7785 = null;
      }
      
      private function init(param1:Array = null) : void
      {
         if(_SafeStr_4000)
         {
            return;
         }
         if(_SafeStr_2590.communication)
         {
            _SafeStr_8124 = new _SafeCls_1160(onUserNftWardrobeMessage);
            _SafeStr_2590.communication.addHabboConnectionMessageEvent(_SafeStr_8124);
            sendGetSelectedNftWardrobeOutfitMessage();
         }
         _SafeStr_3507 = new _SafeCls_58();
         _SafeStr_7464 = new _SafeCls_58();
         _SafeStr_7464.add("wardrobe",new WardrobeModel(this));
         _SafeStr_6543 = new AvatarEditorView(this,param1);
         _SafeStr_7454 = new Dictionary();
         _SafeStr_7454["M"] = new FigureData(this);
         _SafeStr_7454["F"] = new FigureData(this);
         var _loc3_:FigureData = _SafeStr_7454["M"];
         var _loc2_:FigureData = _SafeStr_7454["F"];
         _loc3_.loadAvatarData("hr-100.hd-180-7.ch-215-66.lg-270-79.sh-305-62.ha-1002-70.wa-2007","M");
         _loc2_.loadAvatarData("hr-515-33.hd-600-1.ch-635-70.lg-716-66-62.sh-735-68","F");
         _SafeStr_3507.add("generic",new BodyModel(this));
         _SafeStr_3507.add("head",new HeadModel(this));
         _SafeStr_3507.add("torso",new TorsoModel(this));
         _SafeStr_3507.add("legs",new LegsModel(this));
         if(param1 == null || param1.indexOf("hotlooks") > -1)
         {
            _SafeStr_3507.add("hotlooks",new HotLooksModel(this));
         }
         _SafeStr_3507.add("effects",new EffectsModel(this));
         _SafeStr_3507.add("nfts",new NftAvatarsModel(this));
         _SafeStr_4000 = true;
      }
      
      private function sendGetSelectedNftWardrobeOutfitMessage() : void
      {
         if(_SafeStr_2590.communication)
         {
            _SafeStr_2590.communication.connection.send(new _SafeCls_948());
         }
      }
      
      private function onUserNftWardrobeMessage(param1:_SafeCls_1160) : void
      {
         _SafeStr_3288 = param1.getParser().currentTokenId;
         _SafeStr_9242 = param1.getParser().fallbackFigureString;
         _SafeStr_9647 = param1.getParser().fallbackFigureGender;
         if(hasNftOutfit() && _SafeStr_6543.currentViewId != "nfts")
         {
            loadFallbackFigure();
         }
      }
      
      public function loadAvatarInEditor(param1:String, param2:String, param3:int = 0) : void
      {
         switch(param2)
         {
            case "M":
            case "m":
            case "M":
               param2 = "M";
               break;
            case "F":
            case "f":
            case "F":
               param2 = "F";
               break;
            default:
               param2 = "M";
         }
         this.clubMemberLevel = param3;
         var _loc5_:FigureData = _SafeStr_7454[param2];
         if(_loc5_ == null)
         {
            return;
         }
         _loc5_.loadAvatarData(param1,param2);
         if(param2 != this.gender)
         {
            this.gender = param2;
            var _loc4_:Boolean = true;
         }
         if(_figureString != param1)
         {
            _figureString = param1;
            _loc4_ = true;
         }
         if(_SafeStr_3507 && false)
         {
            for each(var _loc6_ in _SafeStr_3507)
            {
               _loc6_.reset();
            }
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.update();
         }
      }
      
      public function getFigureSetType(param1:String) : ISetType
      {
         if(_SafeStr_7891 == null)
         {
            return null;
         }
         return _SafeStr_7891.getSetType(param1);
      }
      
      public function getPalette(param1:int) : _SafeCls_6065
      {
         if(_SafeStr_7891 == null)
         {
            return null;
         }
         return _SafeStr_7891.getPalette(param1);
      }
      
      public function openWindow(param1:_SafeCls_6088, param2:Array = null, param3:Boolean = false, param4:String = null, param5:String = "generic") : _SafeCls_6138
      {
         _SafeStr_7785 = param1;
         _SafeStr_9067 = param3;
         init(param2);
         selectDefaultCategory(param2,param5);
         return _SafeStr_6543.getFrame(param2,param4);
      }
      
      public function embedToContext(param1:_SafeCls_5986 = null, param2:_SafeCls_6088 = null, param3:Array = null, param4:Boolean = false) : Boolean
      {
         _SafeStr_7785 = param2;
         _SafeStr_9067 = param4;
         init(param3);
         _SafeStr_6543.embedToContext(param1,param3);
         selectDefaultCategory(param3);
         return true;
      }
      
      private function selectDefaultCategory(param1:Array, param2:String = "generic") : void
      {
         var _loc3_:Boolean = param1 != null && param1.length > 0;
         if(param2 != null && (!_loc3_ || param1.indexOf(param2) >= 0))
         {
            toggleAvatarEditorPage(param2);
         }
         else if(_loc3_)
         {
            toggleAvatarEditorPage(param1[0]);
         }
         else
         {
            toggleAvatarEditorPage("generic");
         }
      }
      
      public function get instanceId() : uint
      {
         return _SafeStr_9218;
      }
      
      public function hide() : void
      {
         _SafeStr_6543.hide();
      }
      
      public function getCategoryWindowContainer(param1:String) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_6181 = _SafeStr_3507.getValue(param1) as _SafeCls_6181;
         if(_loc2_ != null)
         {
            return _loc2_.getWindowContainer();
         }
         return null;
      }
      
      public function activateCategory(param1:String) : void
      {
         var _loc2_:_SafeCls_6181 = _SafeStr_3507.getValue(param1) as _SafeCls_6181;
         if(_loc2_)
         {
            _loc2_.switchCategory();
         }
      }
      
      public function getSideContentWindowContainer(param1:String) : _SafeCls_5986
      {
         var _loc2_:ISideContentModel = _SafeStr_7464.getValue(param1) as ISideContentModel;
         if(_loc2_ != null)
         {
            return _loc2_.getWindowContainer();
         }
         return null;
      }
      
      public function toggleAvatarEditorPage(param1:String) : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.toggleCategoryView(param1,false);
         }
      }
      
      public function useClubClothing() : void
      {
         if(_SafeStr_3507 == null)
         {
            return;
         }
         update();
      }
      
      public function disableClubClothing() : void
      {
         if(_SafeStr_3507 == null)
         {
            return;
         }
         update();
      }
      
      public function get figureData() : FigureData
      {
         return _SafeStr_7454[_SafeStr_2253];
      }
      
      public function saveCurrentSelection() : void
      {
         var _loc1_:String = figureData.getFigureString();
         var _loc2_:String = figureData.gender;
         if(_SafeStr_7785 != null)
         {
            _SafeStr_7785.saveFigure(_loc1_,_loc2_);
         }
         else
         {
            if(_SafeStr_2590.communication)
            {
               if(_SafeStr_7275 != null)
               {
                  _SafeStr_2590.communication.connection.send(new SaveUserNftWardrobeMessageComposer(_SafeStr_7275.id));
                  sendGetSelectedNftWardrobeOutfitMessage();
                  _SafeStr_7275 = null;
               }
               else
               {
                  _SafeStr_2590.communication.connection.send(new _SafeCls_851(_loc1_,_loc2_));
               }
            }
            if(hasNftOutfit())
            {
               _SafeStr_3288 = null;
            }
            _SafeStr_2590.events.dispatchEvent(new AvatarUpdateEvent(_loc1_));
            if(_SafeStr_8867)
            {
               if(figureData.avatarEffectType != -1)
               {
                  _SafeStr_2590.inventory.setEffectSelected(figureData.avatarEffectType);
               }
               else
               {
                  _SafeStr_2590.inventory.deselectAllEffects(true);
               }
            }
            _SafeStr_8867 = false;
         }
      }
      
      public function generateDataContent(param1:_SafeCls_6181, param2:String) : CategoryData
      {
         var _loc21_:int = 0;
         if(!param1)
         {
            return null;
         }
         if(!param2)
         {
            return null;
         }
         var _loc8_:Array = [];
         _loc21_ = 0;
         while(_loc21_ < 2)
         {
            _loc8_.push([]);
            _loc21_++;
         }
         var _loc22_:ISetType = getFigureSetType(param2);
         if(!_loc22_)
         {
            return null;
         }
         _loc4_.sort(showClubItemsFirst ? orderByClubDesc : orderByClubAsc);
         if(_SafeStr_9518 || _SafeStr_2590.getBoolean("avatareditor.support.sellablefurni"))
         {
            var _loc20_:BitmapDataAsset = _SafeStr_2590.windowManager.assets.getAssetByName("camera_zoom_in") as BitmapDataAsset;
            var _loc23_:BitmapData = (_loc20_.content as BitmapData).clone();
            var _loc7_:_SafeCls_5986 = AvatarEditorView.THUMB_WINDOW.clone() as _SafeCls_5986;
            _loc7_.name = "GET_MORE";
            var _loc9_:AvatarEditorGridPartItem = new AvatarEditorGridPartItem(null,param1,null,null,false);
            _loc9_.iconImage = null;
            _loc4_.push(null);
         }
         _loc21_ = 0;
         while(_loc21_ < 2)
         {
            var _loc5_:Array = _loc8_[_loc21_] as Array;
            _loc5_.sort(orderPaletteByClub);
            _loc21_++;
         }
         return new CategoryData(_loc4_,_loc8_);
      }
      
      public function isSideContentEnabled() : Boolean
      {
         return _SafeStr_9067;
      }
      
      public function hasInvalidClubItems() : Boolean
      {
         var _loc1_:Boolean = false;
         for each(var _loc2_ in _SafeStr_3507.getValues())
         {
            _loc1_ = _loc2_.hasClubItemsOverLevel(clubMemberLevel);
            if(_loc1_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function hasInvalidSellableItems() : Boolean
      {
         var _loc1_:Boolean = false;
         for each(var _loc2_ in _SafeStr_3507.getValues())
         {
            _loc1_ = _loc2_.hasInvalidSellableItems(_SafeStr_2590.inventory);
            if(_loc1_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function stripClubItems() : void
      {
         for each(var _loc1_ in _SafeStr_3507.getValues())
         {
            _loc1_.stripClubItemsOverLevel(clubMemberLevel);
         }
         figureData.updateView();
      }
      
      public function stripInvalidSellableItems() : void
      {
         for each(var _loc1_ in _SafeStr_3507.getValues())
         {
            _loc1_.stripInvalidSellableItems();
         }
         figureData.updateView();
      }
      
      public function getDefaultColour(param1:String) : int
      {
         var _loc2_:ISetType = getFigureSetType(param1);
         if(_loc2_ != null)
         {
            var _loc3_:_SafeCls_6065 = getPalette(_loc2_.paletteID);
            for each(var _loc4_ in null.colors)
            {
               if(_loc4_.isSelectable && clubMemberLevel >= _loc4_.clubLevel)
               {
                  return _loc4_.id;
               }
            }
         }
         return -1;
      }
      
      private function orderByClubAsc(param1:AvatarEditorGridPartItem, param2:AvatarEditorGridPartItem) : Number
      {
         var _loc4_:Number = param1.partSet?.clubLevel;
         var _loc5_:Number = param2.partSet?.clubLevel;
         var _loc6_:Boolean = param1.partSet?.isSellable;
         var _loc3_:Boolean = param2.partSet?.isSellable;
         if(_loc6_ && !_loc3_)
         {
            return 1;
         }
         if(_loc3_ && !_loc6_)
         {
            return -1;
         }
         if(_loc4_ < _loc5_)
         {
            return -1;
         }
         if(_loc4_ > _loc5_)
         {
            return 1;
         }
         if(param1.partSet.id < param2.partSet.id)
         {
            return -1;
         }
         if(param1.partSet.id > param2.partSet.id)
         {
            return 1;
         }
         return 0;
      }
      
      private function orderByClubDesc(param1:AvatarEditorGridPartItem, param2:AvatarEditorGridPartItem) : Number
      {
         var _loc4_:Number = param1.partSet?.clubLevel;
         var _loc5_:Number = param2.partSet?.clubLevel;
         var _loc6_:Boolean = param1.partSet?.isSellable;
         var _loc3_:Boolean = param2.partSet?.isSellable;
         if(_loc6_ && !_loc3_)
         {
            return 1;
         }
         if(_loc3_ && !_loc6_)
         {
            return -1;
         }
         if(_loc4_ > _loc5_)
         {
            return -1;
         }
         if(_loc4_ < _loc5_)
         {
            return 1;
         }
         if(param1.partSet.id > param2.partSet.id)
         {
            return -1;
         }
         if(param1.partSet.id < param2.partSet.id)
         {
            return 1;
         }
         return 0;
      }
      
      private function orderPaletteByClub(param1:AvatarEditorGridColorItem, param2:AvatarEditorGridColorItem) : Number
      {
         var _loc3_:Number = param1.partColor == null ? -1 : param1.partColor.clubLevel as Number;
         var _loc4_:Number = param2.partColor == null ? -1 : param2.partColor.clubLevel as Number;
         if(_loc3_ < _loc4_)
         {
            return -1;
         }
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(param1.partColor.index < param2.partColor.index)
         {
            return -1;
         }
         if(param1.partColor.index > param2.partColor.index)
         {
            return 1;
         }
         return 0;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function set gender(param1:String) : void
      {
         if(_SafeStr_2253 == param1)
         {
            return;
         }
         _SafeStr_2253 = param1;
         for each(var _loc2_ in _SafeStr_3507)
         {
            _loc2_.reset();
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.update();
         }
      }
      
      public function get handler() : AvatarEditorMessageHandler
      {
         return _SafeStr_2590.handler;
      }
      
      public function get wardrobe() : WardrobeModel
      {
         if(!_SafeStr_4000)
         {
            return null;
         }
         return _SafeStr_7464.getValue("wardrobe");
      }
      
      public function get effects() : EffectsModel
      {
         if(!_SafeStr_4000)
         {
            return null;
         }
         return _SafeStr_3507.getValue("effects");
      }
      
      public function set clubMemberLevel(param1:int) : void
      {
         _SafeStr_7906 = param1;
      }
      
      public function get clubMemberLevel() : int
      {
         if(!_SafeStr_7906)
         {
            return _SafeStr_2590.sessionData.clubLevel;
         }
         return _SafeStr_7906;
      }
      
      public function verifyClubLevel() : Boolean
      {
         return _SafeStr_2590.catalog.verifyClubLevel();
      }
      
      private function get showClubItemsFirst() : Boolean
      {
         return _SafeStr_2590.getBoolean("avatareditor.show.clubitems.first");
      }
      
      private function showClubItemsDimmedConfiguration() : Boolean
      {
         return _SafeStr_2590.getBoolean("avatareditor.show.clubitems.dimmed");
      }
      
      public function get manager() : HabboAvatarEditorManager
      {
         return _SafeStr_2590;
      }
      
      public function update() : void
      {
         var _loc1_:* = null;
         var _loc2_:* = null;
         for each(_loc1_ in _SafeStr_3507)
         {
            _loc1_.reset();
         }
         for each(_loc2_ in _SafeStr_7464)
         {
            _loc2_.reset();
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.update();
         }
      }
      
      public function setAvatarEffectType(param1:int) : void
      {
         figureData.avatarEffectType = param1;
         figureData.updateView();
         _SafeStr_8867 = true;
      }
      
      public function setNftOutfit(param1:NftOutfit) : void
      {
         _SafeStr_7275 = param1;
         _SafeStr_9463 = figureData.getFigureString();
         _SafeStr_9563 = figureData.gender;
      }
      
      public function hasSetNftOutfitInViewer() : Boolean
      {
         return _SafeStr_7275 != null;
      }
      
      public function loadNftFigure() : void
      {
         var _loc1_:NftAvatarsModel = null;
         var _loc2_:NftOutfit = null;
         if(_SafeStr_7275)
         {
            loadAvatarInEditor(_SafeStr_7275.figure,_SafeStr_7275.gender,_SafeStr_7906);
         }
         else if(_SafeStr_3288 != null)
         {
            _loc1_ = _SafeStr_3507.getValue("nfts");
            if(_loc1_)
            {
               _loc2_ = _loc1_.getNftAvatarByTokenId(_SafeStr_3288);
               if(_loc2_)
               {
                  setNftOutfit(_loc2_);
                  loadAvatarInEditor(_loc2_.figure,_loc2_.gender,_SafeStr_7906);
               }
            }
         }
      }
      
      public function loadRollbackFigure() : void
      {
         if(_SafeStr_7275)
         {
            loadAvatarInEditor(_SafeStr_9463,_SafeStr_9563,_SafeStr_7906);
         }
      }
      
      public function loadFallbackFigure() : void
      {
         if(_SafeStr_9242)
         {
            loadAvatarInEditor(_SafeStr_9242,_SafeStr_9647,_SafeStr_7906);
         }
      }
      
      public function hasNftOutfit() : Boolean
      {
         return _SafeStr_3288 != null;
      }
      
      public function get view() : AvatarEditorView
      {
         return _SafeStr_6543;
      }
      
      public function openHabboClubAdWindow() : void
      {
         if(_SafeStr_2590.catalog)
         {
            _SafeStr_2590.catalog.openClubCenter();
         }
      }
      
      public function isDevelopmentEditor() : Boolean
      {
         return _SafeStr_9218 == 3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_851 = "_-92u"
 * @identifier _SafeCls_948 = "_-VV"
 * @identifier _SafeCls_1160 = "_-rv"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5976 = "_-M1T"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6065 = "_-E1g"
 * @identifier _SafeCls_6088 = "_-qx"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafePkg_345 = "_-I21"
 * @identifier _SafePkg_433 = "_-qy"
 * @identifier _SafePkg_852 = "_-Z8"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_3288 = "_-s1d"
 * @identifier _SafeStr_3507 = "_-S1m"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7275 = "_-hj"
 * @identifier _SafeStr_7454 = "_-wU"
 * @identifier _SafeStr_7464 = "_-42k"
 * @identifier _SafeStr_7785 = "_-51"
 * @identifier _SafeStr_7891 = "_-Bv"
 * @identifier _SafeStr_7906 = "_-Y1O"
 * @identifier _SafeStr_8124 = "_-Z3"
 * @identifier _SafeStr_8867 = "_-F2a"
 * @identifier _SafeStr_9067 = "_-r1z"
 * @identifier _SafeStr_9218 = "_-C1h"
 * @identifier _SafeStr_9242 = "_-ch"
 * @identifier _SafeStr_9463 = "_-wx"
 * @identifier _SafeStr_9518 = "_-g18"
 * @identifier _SafeStr_9563 = "_-F9"
 * @identifier _SafeStr_9647 = "_-u18"
 */
