package com.sulake.habbo.friendbar.onBoardingHc
{
   import _SafePkg_283._SafeCls_471;
   import _SafePkg_283._SafeCls_909;
   import _SafePkg_1416._SafeCls_1420;
   import _SafePkg_1416._SafeCls_1415;
   import _SafePkg_348._SafeCls_347;
   import _SafePkg_348._SafeCls_535;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.Timer;
   import onBoardingHcUi.Button;
   import onBoardingHcUi.Dimmer;
   import onBoardingHcUi.LoaderUI;
   import onBoardingHcUi.NineSplitSprite;
   import onBoardingHcUi.WaitIndicator;
   
   public class NameChangeDialog implements _SafeCls_47
   {
      
      private static const IDLE_TIME_MS:int = 500;
      
      private var input_error_alert_hitch_png:Class = _SafeCls_6502;
      
      protected var _style:int = 1;
      
      private var _disposed:Boolean;
      
      protected var _context:_SafeCls_6261;
      
      private var _SafeStr_9657:Boolean;
      
      protected var _SafeStr_6629:Sprite;
      
      private var _SafeStr_8601:Dimmer;
      
      protected var _SafeStr_6555:TextField;
      
      protected var _submitButton:Button;
      
      protected var _skipButton:Button;
      
      private var _SafeStr_2198:Sprite;
      
      protected var _SafeStr_6793:Bitmap;
      
      protected var _SafeStr_7360:Bitmap;
      
      private var _inputClickedAlready:Boolean;
      
      protected var _SafeStr_6711:Bitmap;
      
      private var _SafeStr_7159:Timer;
      
      protected var _SafeStr_6743:WaitIndicator;
      
      protected var _container:Sprite;
      
      private var _SafeStr_10111:String;
      
      protected var _inputDefaultString:String;
      
      protected var _SafeStr_6736:Sprite;
      
      protected var _dialogWidth:int;
      
      private var _SafeStr_9469:IMessageEvent;
      
      private var _SafeStr_9729:IMessageEvent;
      
      public function NameChangeDialog(param1:_SafeCls_6261, param2:Sprite, param3:int)
      {
         super();
         _context = param1;
         _container = param2;
         _dialogWidth = param3;
         init();
         _SafeStr_9469 = param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_471(onChangeUserNameResult));
         _SafeStr_9729 = param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_909(onCheckUserNameResult));
         _SafeStr_7159 = new Timer(500,1);
         _SafeStr_7159.addEventListener("timer",onIdleTimer);
      }
      
      private function onChangeUserNameResult(param1:_SafeCls_471) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1415 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         claimNameResponse(_loc2_.resultCode,_loc2_.name,_loc2_.nameSuggestions);
      }
      
      private function onCheckUserNameResult(param1:_SafeCls_909) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1420 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         checkNameResponse(_loc2_.resultCode,_loc2_.name,_loc2_.nameSuggestions);
      }
      
      protected function init() : void
      {
         _SafeStr_6629 = LoaderUI.createFrame(_context.getLocalization("rename.title","Pick a name for your character"),"",new Rectangle(-_dialogWidth / 2,0,_dialogWidth,1),_style);
         var _loc4_:int = 23;
         var _loc3_:int = _dialogWidth - _loc4_ * 2;
         var _loc1_:int = _dialogWidth - 12;
         _SafeStr_6629.x = 5;
         var _loc10_:Boolean = false;
         var _loc6_:TextField = LoaderUI.createTextField(_context.getLocalization("rename.subtitle","You are a unique and beautiful snowflake."),20,0,true,false,false,_loc10_);
         _loc6_.x = _loc4_;
         LoaderUI.addEtching(_loc6_);
         var _loc8_:TextField = LoaderUI.createTextField(_context.getLocalization("rename.description","In Habbo, we all sign in using a unique name, so go ahead and enter yours. There\'s no need to use your real one - stage names are perfectly ok."),12,0,false,true,false,_loc10_);
         _SafeStr_6629.addChild(_loc8_);
         _loc8_.x = _loc4_;
         _loc8_.width = _loc3_;
         LoaderUI.addEtching(_loc8_);
         var _loc2_:Sprite = new Sprite();
         _SafeStr_6711 = NineSplitSprite.INPUT_FIELD.render(_loc3_,50);
         _loc2_.addChild(_SafeStr_6711);
         _SafeStr_6629.addChild(_loc2_);
         _loc2_.x = _loc4_;
         var _loc7_:TextField = LoaderUI.createTextField(_context.getLocalization("rename.accepted","WE ACCEPT LETTERS AND NUMBERS. NOT VISA OR MASTERCARD."),9,4342338,true,false,false,_loc10_);
         _SafeStr_6629.addChild(_loc7_);
         _loc7_.x = _loc4_ + 5;
         LoaderUI.addEtching(_loc7_);
         var _loc11_:TextField = LoaderUI.createTextField(_context.getLocalization("rename.warning","Once you\'ve selected a name for your character, you can\'t change it anymore, so please pay a bit of attention to your selection."),16,4342338,false,true,false,false);
         _loc11_.width = _loc3_ - 66;
         LoaderUI.addEtching(_loc11_);
         var _loc5_:Bitmap = NineSplitSprite.BORDER_SUNK.render(_loc3_,_loc11_.height + 24);
         _SafeStr_6736 = new Sprite();
         _SafeStr_6736.addChild(_loc11_);
         _loc11_.x = 50;
         _loc11_.y = 12;
         _SafeStr_6629.addChild(_SafeStr_6736);
         _SafeStr_6736.x = _loc4_;
         _inputDefaultString = _context.getLocalization("name","Click here to type a name");
         _SafeStr_6555 = LoaderUI.createTextField(_inputDefaultString,14,8947848,true,false,true,false);
         _SafeStr_6629.addChild(_SafeStr_6555);
         _SafeStr_6555.x = _loc2_.x + 16;
         _SafeStr_6555.y = _loc2_.y + int((_loc2_.height - _SafeStr_6555.height) / 2);
         _SafeStr_6555.width = _loc2_.width - 30;
         _SafeStr_6555.addEventListener("click",onInputClicked);
         _SafeStr_6555.addEventListener("change",onInputChange);
         _SafeStr_6743 = new WaitIndicator(_style);
         _SafeStr_6629.addChild(_SafeStr_6743);
         _SafeStr_6743.y = _loc2_.y + int(_loc2_.height / 2);
         _SafeStr_6743.x = _loc2_.x + _loc2_.width - int(_SafeStr_6793.width / 2) - 15;
         _SafeStr_6743.visible = false;
         _loc2_.addEventListener("click",onInputBackgroundClicked);
         var _loc9_:int = -50;
         LoaderUI.resizeFrame(_SafeStr_6629,_dialogWidth,_loc9_);
         _SafeStr_6629.y = -(int(_loc9_ / 2));
         _SafeStr_8601 = new Dimmer();
         _container.addChild(_SafeStr_6629);
      }
      
      private function onIdleTimer(param1:TimerEvent) : void
      {
         checkName(_SafeStr_6555.text);
      }
      
      public function setNameClaimed(param1:Boolean) : void
      {
         _SafeStr_9657 = param1;
      }
      
      protected function onInputChange(param1:Event) : void
      {
         if(_SafeStr_7159 != null)
         {
            _SafeStr_7159.reset();
            _SafeStr_7159.start();
         }
         removeIndicators();
      }
      
      protected function onInputBackgroundClicked(param1:MouseEvent) : void
      {
         _context.stage.focus = _SafeStr_6555;
         onInputClicked(null);
      }
      
      protected function onInputClicked(param1:Event) : void
      {
         if(_inputClickedAlready)
         {
            return;
         }
         _inputClickedAlready = true;
         _SafeStr_6555.text = "";
         _SafeStr_6555.textColor = _style == 2 ? 6710886 : 0;
         _SafeStr_6555.removeEventListener("click",onInputClicked);
         onInputChange(null);
      }
      
      public function submitName() : void
      {
         claimName(_SafeStr_6555.text);
      }
      
      private function get nameChanged() : Boolean
      {
         return _SafeStr_6555 != null && _SafeStr_6555.text != _context.getLocalization("name",_inputDefaultString);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _context.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_9469);
         _context.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_9729);
         if(_SafeStr_8601)
         {
            _container.removeChild(_SafeStr_8601);
         }
         if(_SafeStr_6629)
         {
            _container.removeChild(_SafeStr_6629);
         }
         if(_SafeStr_6743 != null)
         {
            _SafeStr_6743.dispose();
            _SafeStr_6743 = null;
         }
         _SafeStr_8601 = null;
         _SafeStr_6555 = null;
         _submitButton = null;
         _skipButton = null;
         _SafeStr_2198 = null;
         _SafeStr_6793 = null;
         _SafeStr_6711 = null;
         _SafeStr_6629 = null;
         _context = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function claimNameResponse(param1:int, param2:Object, param3:Array) : void
      {
         nameIsCorrect = false;
         switch(param1)
         {
            case _SafeCls_471._SafeStr_3827:
               nameIsCorrect = true;
               _context.nameChangeCompleted();
               _context.editorFinished();
               break;
            case _SafeCls_471._SafeStr_3838:
               showErrorMessage(_context.getLocalization("rename.error.too_long","OOPS! YOUR NAME\'S TOO LONG TO REMEMBER"));
               break;
            case _SafeCls_471._SafeStr_3841:
               showErrorMessage(_context.getLocalization("rename.error.too_short","OOPS! YOUR NAME\'S TOO SHORT TO PRONOUNCE."));
               break;
            case _SafeCls_471._SafeStr_3829:
               showErrorMessage(_context.getLocalization("rename.error.words","OOPS! THINK HARDER - THAT\'S NOT A VERY NICE NAME."));
               break;
            case _SafeCls_471._SafeStr_3845:
            case _SafeCls_471._SafeStr_3989:
               showErrorMessage(_context.getLocalization("rename.error.taken","OOPS! SOMEONE\'S ALREADY USING THAT NAME."));
         }
      }
      
      public function claimNameFailed(param1:String) : void
      {
      }
      
      private function claimName(param1:String) : void
      {
         if(_SafeStr_9657)
         {
            _context.nameChangeCompleted();
         }
         _context.communicationManager.connection.send(new _SafeCls_535(param1));
         _context.nameChangeCompleted();
      }
      
      public function checkNameResponse(param1:int, param2:String, param3:Array) : void
      {
         if(_SafeStr_6555 == null || _SafeStr_6555.text != param2)
         {
            return;
         }
         if(_SafeStr_6743 != null)
         {
            _SafeStr_6743.visible = false;
         }
         nameIsCorrect = false;
         switch(param1)
         {
            case _SafeCls_471._SafeStr_3827:
               nameIsCorrect = true;
               break;
            case _SafeCls_471._SafeStr_3838:
               showErrorMessage(_context.getLocalization("rename.error.too_long","OOPS! YOUR NAME\'S TOO LONG TO REMEMBER"));
               break;
            case _SafeCls_471._SafeStr_3841:
               showErrorMessage(_context.getLocalization("rename.error.too_short","OOPS! YOUR NAME\'S TOO SHORT TO PRONOUNCE."));
               break;
            case _SafeCls_471._SafeStr_3829:
               showErrorMessage(_context.getLocalization("rename.error.words","OOPS! THINK HARDER - THAT\'S NOT A VERY NICE NAME."));
               break;
            case _SafeCls_471._SafeStr_3845:
            case _SafeCls_471._SafeStr_3989:
               showErrorMessage(_context.getLocalization("rename.error.taken","OOPS! SOMEONE\'S ALREADY USING THAT NAME."));
         }
         if(_SafeStr_6736 != null)
         {
            _SafeStr_6736.visible = !nameIsCorrect;
            _context.showHideButtons(nameIsCorrect);
         }
      }
      
      public function checkNameFailed(param1:String) : void
      {
      }
      
      private function checkName(param1:String) : void
      {
         if(!param1 || param1.length == 0)
         {
            return;
         }
         _context.communicationManager.connection.send(new _SafeCls_347(param1));
         if(_SafeStr_6743 != null)
         {
            _SafeStr_6743.visible = true;
         }
      }
      
      protected function get nameIsCorrect() : Boolean
      {
         return _SafeStr_6793 != null && _SafeStr_6793.visible;
      }
      
      protected function set nameIsCorrect(param1:Boolean) : void
      {
         param1 = true;
         if(_SafeStr_6793 != null)
         {
            _SafeStr_6793.visible = param1;
         }
         if(_SafeStr_7360 != null)
         {
            _SafeStr_7360.visible = !param1;
         }
         if(_submitButton != null)
         {
            _submitButton.active = true;
            if(_style == 2)
            {
               _submitButton.visible = true;
               _submitButton.active = nameChanged ? param1 : true;
            }
            else
            {
               _submitButton.visible = param1 && nameChanged;
            }
         }
         if(_skipButton != null)
         {
            if(_style == 2)
            {
               _skipButton.visible = nameChanged;
            }
         }
      }
      
      private function showErrorMessage(param1:String) : void
      {
         var _loc5_:TextField = null;
         var _loc4_:Bitmap = null;
         var _loc2_:Shape = null;
         var _loc3_:int = _SafeStr_6711.width;
         var _loc6_:int = _SafeStr_6711.height;
         _SafeStr_6711.bitmapData = _style == 2 ? NineSplitSprite.INPUT_ERROR_HITCH.render(_loc3_,_loc6_).bitmapData : NineSplitSprite.INPUT_ERROR.render(_loc3_,_loc6_).bitmapData;
         removeIndicators();
         if(_SafeStr_7360 != null)
         {
            _SafeStr_7360.visible = true;
         }
         if(_style == 1)
         {
            _loc5_ = LoaderUI.createTextField(param1,9,16777215,true);
            _loc4_ = LoaderUI.createBalloon(_loc5_.width + 30,_loc5_.height + 17,-1,true,11411485);
            _SafeStr_2198 = new Sprite();
            _SafeStr_2198.addChild(_loc4_);
            _SafeStr_2198.addChild(_loc5_);
            _loc5_.x = 15;
            _loc5_.y = 14;
         }
         else
         {
            _loc5_ = LoaderUI.createTextField(param1,10,16777215);
            _loc2_ = LoaderUI.createScale9GridShapeFromImage(Bitmap(new input_error_alert_hitch_png()).bitmapData,new Rectangle(3,3,5,5));
            _loc3_ = _SafeStr_6711.width;
            if(_loc5_.width > _loc3_)
            {
               _loc3_ = _loc5_.width + 20;
            }
            _loc2_.width = _loc3_;
            _loc2_.height = _SafeStr_6711.height - 11;
            _SafeStr_2198 = new Sprite();
            _SafeStr_2198.addChild(_loc2_);
            _SafeStr_2198.addChild(_loc5_);
            _loc5_.x = 16;
            _loc5_.y = int((_loc2_.height - _loc5_.height) / 2);
         }
         _SafeStr_6629.addChild(_SafeStr_2198);
         if(_style == 1)
         {
            _SafeStr_2198.x = int((_SafeStr_6629.width - _SafeStr_2198.width) / 2);
            _SafeStr_2198.y = _SafeStr_6711.parent.y + _SafeStr_6711.height;
            _SafeStr_2198.filters = [new GlowFilter(0,0.24,6,6)];
         }
         else
         {
            _SafeStr_2198.x = _SafeStr_6711.parent.x;
            _SafeStr_2198.y = _SafeStr_6711.parent.y + _SafeStr_6711.height + 4;
         }
      }
      
      private function removeIndicators() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(_SafeStr_2198 != null && _SafeStr_6629.contains(_SafeStr_2198))
         {
            _loc1_ = _SafeStr_6711.width;
            _loc2_ = _SafeStr_6711.height;
            _SafeStr_6711.bitmapData = _style == 2 ? NineSplitSprite.INPUT_CORRECTED_HITCH.render(_loc1_,_loc2_).bitmapData : NineSplitSprite.INPUT_CORRECTED.render(_loc1_,_loc2_).bitmapData;
            _SafeStr_6629.removeChild(_SafeStr_2198);
         }
         _SafeStr_6793.visible = false;
         if(_SafeStr_7360 != null)
         {
            _SafeStr_7360.visible = false;
         }
      }
      
      public function set preSelectedGender(param1:String) : void
      {
         _SafeStr_10111 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_347 = "_-20"
 * @identifier _SafeCls_471 = "_-02E"
 * @identifier _SafeCls_535 = "_-we"
 * @identifier _SafeCls_909 = "_-a1M"
 * @identifier _SafeCls_1415 = "_-p8"
 * @identifier _SafeCls_1420 = "_-U1P"
 * @identifier _SafeCls_6261 = "_-za"
 * @identifier _SafeCls_6502 = "input_error_alert_hitch_png$f72dd037ac3ec709bb67b5744cf73c35-84275478"
 * @identifier _SafePkg_283 = "_-E2l"
 * @identifier _SafePkg_348 = "_-b1O"
 * @identifier _SafePkg_1416 = "_-Kn"
 * @identifier _SafeStr_2198 = "_-cd"
 * @identifier _SafeStr_3827 = "_-cf"
 * @identifier _SafeStr_3829 = "_-lk"
 * @identifier _SafeStr_3838 = "_-r14"
 * @identifier _SafeStr_3841 = "_-T1Y"
 * @identifier _SafeStr_3845 = "_-LM"
 * @identifier _SafeStr_3989 = "_-b1I"
 * @identifier _SafeStr_6555 = "_-n15"
 * @identifier _SafeStr_6629 = "_-N1O"
 * @identifier _SafeStr_6711 = "_-S1e"
 * @identifier _SafeStr_6736 = "_-JK"
 * @identifier _SafeStr_6743 = "_-E2Y"
 * @identifier _SafeStr_6793 = "_-y1y"
 * @identifier _SafeStr_7159 = "_-5q"
 * @identifier _SafeStr_7360 = "_-61F"
 * @identifier _SafeStr_8601 = "_-F28"
 * @identifier _SafeStr_9469 = "_-d11"
 * @identifier _SafeStr_9657 = "_-i1i"
 * @identifier _SafeStr_9729 = "_-I2B"
 * @identifier _SafeStr_10111 = "_-p1V"
 */
