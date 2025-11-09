package com.sulake.habbo.friendbar.onBoardingHc
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.friendbar.onBoardingHcSteps.AvatarEditor;
   import com.sulake.habbo.friendbar.onBoardingHcSteps.Background;
   import com.sulake.habbo.friendbar.onBoardingHcSteps.RoomPicker;
   import com.sulake.habbo.localization._SafeCls_52;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import onBoardingHcUi.LoaderUI;
   
   public class OnBoardingHcFlow extends Sprite implements _SafeCls_6261, _SafeCls_47
   {
      
      public static const _SafeStr_10443:String = "NewUserFlowFinished";
      
      private static const LOGO_AREA_HEIGHT:int = 95;
      
      private static const MAIN_AREA_MARGIN:int = 0;
      
      public static const AVATAR_NAME_CHANGE:int = 0;
      
      public static const _SafeStr_10755:int = 1;
      
      public static var ubuntu_regular:Class = _SafeCls_6407;
      
      public static var ubuntu_bold:Class = _SafeCls_6405;
      
      public static var ubuntu_italic:Class = _SafeCls_6406;
      
      public static var ubuntu_bold_italic:Class = _SafeCls_6404;
      
      private static const habbo_logo_png:Class = _SafeCls_6471;
      
      private var _background:Background;
      
      private var _avatarEditor:AvatarEditor;
      
      private var _SafeStr_6868:Sprite;
      
      private var _SafeStr_6629:NameChangeDialog;
      
      private var _SafeStr_6970:Sprite;
      
      private var _SafeStr_9058:RoomPicker;
      
      private var _SafeStr_2472:Boolean;
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _communicationManager:_SafeCls_59;
      
      private var _SafeStr_2198:Sprite;
      
      private var _SafeStr_10106:Boolean;
      
      private var _SafeStr_9657:Boolean;
      
      private var _mainSprite:Sprite;
      
      private var _SafeStr_2846:Sprite;
      
      private var _selectedName:String;
      
      private var _isFemale:Boolean;
      
      private var _SafeStr_6946:TextField;
      
      private var _SafeStr_10227:TextField;
      
      private var _showHcItems:Boolean;
      
      private var _SafeStr_8652:int = 535;
      
      private var _nameAreaWidth:int = 400;
      
      private var _SafeStr_2382:Array = [];
      
      public function OnBoardingHcFlow(param1:_SafeCls_4301, param2:_SafeCls_52, param3:_SafeCls_59)
      {
         super();
         _avatarRenderManager = param1;
         _localizationManager = param2;
         _communicationManager = param3;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         if(_background)
         {
            removeChild(_background);
            _background.dispose();
            _background = null;
         }
         if(_avatarEditor)
         {
            _avatarEditor.dispose();
            _avatarEditor = null;
         }
         if(_SafeStr_6629)
         {
            _SafeStr_6629.dispose();
            _SafeStr_6629 = null;
         }
         if(_SafeStr_6868)
         {
            _SafeStr_6868 = null;
         }
         if(_SafeStr_6970 != null)
         {
            _SafeStr_6970 = null;
         }
         if(_mainSprite != null)
         {
            removeChild(_mainSprite);
            _mainSprite = null;
         }
         _avatarRenderManager = null;
         _localizationManager = null;
         _communicationManager = null;
         stage.removeChild(this);
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function init(param1:Array) : void
      {
         _SafeStr_2382 = param1;
         stage.addEventListener("resize",onStageResize);
         _background = new Background();
         addChild(_background);
         _SafeStr_2846 = new Sprite();
         addChild(_SafeStr_2846);
         var _loc2_:Bitmap = new habbo_logo_png();
         _loc2_.x = 40;
         _loc2_.y = 40;
         _SafeStr_2846.addChild(_loc2_);
         _mainSprite = new Sprite();
         addChild(_mainSprite);
         _mainSprite.y = 95;
         _mainSprite.x = 0;
         _avatarEditor = new AvatarEditor(this);
         _avatarEditor.showHcItems(_showHcItems);
         _mainSprite.addChild(_avatarEditor);
         _SafeStr_6868 = new Sprite();
         _SafeStr_6868.x = _SafeStr_8652;
         _SafeStr_6868.y = 95;
         _SafeStr_6868.visible = true;
         _mainSprite.addChild(_SafeStr_6868);
         _SafeStr_6970 = new Sprite();
         _SafeStr_6970.x = 0;
         _SafeStr_6970.y = 95;
         _SafeStr_6970.visible = false;
         _mainSprite.addChild(_SafeStr_6970);
         if(isRoomPickingNeeded)
         {
            _SafeStr_9058 = new RoomPicker(this,_SafeStr_6970);
            _SafeStr_9058.fetchThumbnails();
         }
         if(!_SafeStr_2382)
         {
            dispatchEvent(new Event("NewUserFlowFinished"));
            return;
         }
         if(_SafeStr_2382.indexOf(0) >= 0)
         {
         }
         if(_SafeStr_2382.indexOf(1) >= 0)
         {
         }
         if(_SafeStr_2382.indexOf(0) >= 0)
         {
            startNameChange();
         }
         else
         {
            startRoomPicking();
         }
      }
      
      public function setHcVisibility(param1:Boolean) : void
      {
         _showHcItems = param1;
      }
      
      private function onStageResize(param1:Event) : void
      {
         if(disposed)
         {
            return;
         }
         layoutMainElements();
      }
      
      private function layoutMainElements() : void
      {
         var _loc2_:int = 0;
         if(_background != null)
         {
            _background.resize();
         }
         if(_SafeStr_6970)
         {
            _SafeStr_6970.x = 0;
         }
         if(!_SafeStr_6946)
         {
            _SafeStr_6946 = LoaderUI.createTextField("intro",40,16777215,false,true,false,false,"left");
            _SafeStr_6946.x = 185;
            _SafeStr_6946.y = 45;
            _SafeStr_6946.width = 500;
            _SafeStr_6946.multiline = false;
            _SafeStr_6946.thickness = 50;
            _SafeStr_2846.addChild(_SafeStr_6946);
         }
         var _loc1_:int = _mainSprite.width + 20;
         if(stage.stageWidth > _loc1_)
         {
            _loc2_ = (stage.stageWidth - _loc1_) / 2;
            if(_loc2_ < 0)
            {
               _loc2_ = 0;
            }
            _mainSprite.x = _loc2_;
         }
         else
         {
            _mainSprite.x = 0;
         }
         if(_avatarEditor)
         {
            _avatarEditor.x = 0;
            _SafeStr_8652 = _avatarEditor.x + _avatarEditor.width - 125;
         }
         if(_SafeStr_6868)
         {
            _SafeStr_6868.x = _SafeStr_8652;
         }
         _mainSprite.y = 95;
      }
      
      public function getLocalization(param1:String, param2:String = null) : String
      {
         if(!_localizationManager)
         {
            return param2;
         }
         return _localizationManager.getLocalization(param1,param2);
      }
      
      public function getProperty(param1:String, param2:String = null) : String
      {
         if(!_localizationManager)
         {
            return param2;
         }
         var _loc3_:String = _localizationManager.getProperty(param1);
         return _loc3_ ? _loc3_ : param2;
      }
      
      public function showErrorMessage(param1:String) : void
      {
         var _loc3_:TextField = LoaderUI.createTextField(param1,9,16777215,true);
         LoaderUI.addEtching(_loc3_,true);
         var _loc2_:Bitmap = LoaderUI.createBalloon(_loc3_.width + 30,_loc3_.height + 17,-1,true,11411485);
         if(_SafeStr_2198)
         {
            removeChild(_SafeStr_2198);
         }
         _SafeStr_2198 = new Sprite();
         _SafeStr_2198.addChild(_loc2_);
         _SafeStr_2198.addChild(_loc3_);
         _loc3_.x = 15;
         _loc3_.y = 14;
         _mainSprite.addChild(_SafeStr_2198);
         _SafeStr_2198.x = 766;
         _SafeStr_2198.y = 577;
         _SafeStr_2198.filters = [new GlowFilter(0,0.24,6,6)];
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
      
      public function get selectedName() : String
      {
         return _selectedName;
      }
      
      public function get isFemale() : Boolean
      {
         return _isFemale;
      }
      
      public function get communicationManager() : _SafeCls_59
      {
         return _communicationManager;
      }
      
      public function editorFinished() : void
      {
         if(isRoomPickingNeeded)
         {
            startRoomPicking();
         }
         else
         {
            dispatchEvent(new Event("NewUserFlowFinished"));
         }
      }
      
      public function setHcMembership(param1:Boolean) : void
      {
         _SafeStr_10106 = param1;
      }
      
      public function submitName() : void
      {
         if(_SafeStr_6629 != null && _SafeStr_6868.visible)
         {
            _SafeStr_6629.submitName();
         }
         else
         {
            nameChangeCompleted();
            editorFinished();
         }
      }
      
      private function startNameChange() : void
      {
         if(!_SafeStr_6629)
         {
            _SafeStr_6629 = new HitchNameChangeDialog(this,_SafeStr_6868,getNameAreaWidth());
         }
         if(_SafeStr_6970)
         {
            _SafeStr_6970.visible = false;
         }
         _SafeStr_6868.visible = true;
         _SafeStr_6868.x = _SafeStr_8652;
         _SafeStr_6629.preSelectedGender = _avatarEditor.gender;
         layoutMainElements();
         showChooseStyleHeader();
      }
      
      public function setNameGender(param1:String, param2:Boolean) : void
      {
         _selectedName = param1;
         _isFemale = param2;
      }
      
      public function setIsFemale(param1:Boolean) : void
      {
         _isFemale = param1;
      }
      
      public function nameChangeCompleted(param1:Boolean = true) : void
      {
         _SafeStr_9657 = param1;
         _avatarEditor.nameChangeCompleted(param1);
      }
      
      public function showHideButtons(param1:Boolean) : void
      {
         _avatarEditor.showHideButtons(param1);
      }
      
      private function get isRoomPickingNeeded() : Boolean
      {
         return _SafeStr_2382.indexOf(1) >= 0;
      }
      
      private function startRoomPicking() : void
      {
         if(_SafeStr_9058 == null)
         {
            return;
         }
         _avatarEditor.visible = false;
         _avatarEditor.showHideGrid(false);
         _SafeStr_6868.visible = false;
         _SafeStr_6970.visible = true;
         _SafeStr_9058.init();
         layoutMainElements();
         showPickRoomHeader();
      }
      
      public function showPickRoomHeader() : void
      {
         if(_SafeStr_6946)
         {
            _SafeStr_6946.width = 650;
            _SafeStr_6946.htmlText = getLocalization("onboarding.choose.your.room","Choose your room");
         }
      }
      
      public function showChooseStyleHeader() : void
      {
         if(_SafeStr_6946)
         {
            _SafeStr_6946.width = 650;
            _SafeStr_6946.htmlText = getLocalization("onboarding.choose.your.style","My looks");
         }
      }
      
      public function roomPickingCompleted() : void
      {
         dispatchEvent(new Event("NewUserFlowFinished"));
      }
      
      public function get debugText() : TextField
      {
         return null;
      }
      
      public function getNameAreaX() : int
      {
         return _SafeStr_8652;
      }
      
      public function getNameAreaWidth() : int
      {
         return _nameAreaWidth;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_6261 = "_-za"
 * @identifier _SafeCls_6404 = "Ubuntu-BI_ttf$c988da7ac110eb02a2bfd2b2e8656d9c-1452697418"
 * @identifier _SafeCls_6405 = "Ubuntu-B_ttf$588900d94ad404c9e522ac03f5769ff4-2129910602"
 * @identifier _SafeCls_6406 = "Ubuntu-I_ttf$bffb558e050ddf37f40884d0ec6008a4-2117472873"
 * @identifier _SafeCls_6407 = "Ubuntu-R_ttf$d3652d8c315b8cb11157f3ee5c0c1c03-2134256491"
 * @identifier _SafeCls_6471 = "logo_new_png$eab7b32ed322db253da06340a0223b68-2139353079"
 * @identifier _SafeStr_2198 = "_-cd"
 * @identifier _SafeStr_2382 = "_-Ts"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2846 = "_-s1"
 * @identifier _SafeStr_6629 = "_-N1O"
 * @identifier _SafeStr_6868 = "_-N2n"
 * @identifier _SafeStr_6946 = "_-qP"
 * @identifier _SafeStr_6970 = "_-B1v"
 * @identifier _SafeStr_8652 = "_-i1O"
 * @identifier _SafeStr_9058 = "_-H2T"
 * @identifier _SafeStr_9657 = "_-i1i"
 * @identifier _SafeStr_10106 = "_-gH"
 * @identifier _SafeStr_10227 = "_-y1c"
 * @identifier _SafeStr_10443 = "_-D1M"
 * @identifier _SafeStr_10755 = "_-628"
 */
