package com.sulake.habbo.friendbar.onBoardingHc
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import onBoardingHcUi.LoaderUI;
   import onBoardingHcUi.NineSplitSprite;
   import onBoardingHcUi.WaitIndicator;
   
   public class HitchNameChangeDialog extends NameChangeDialog
   {
      
      private var icon_name_ok_png:Class = _SafeCls_6501;
      
      private var icon_name_alert_png:Class = _SafeCls_6500;
      
      public function HitchNameChangeDialog(param1:_SafeCls_6261, param2:Sprite, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function init() : void
      {
         _style = 2;
         _SafeStr_6629 = LoaderUI.createFrame("","",new Rectangle(-_dialogWidth / 2,0,_dialogWidth,1),_style);
         _container.addChild(_SafeStr_6629);
         var _loc5_:int = 0;
         var _loc4_:int = 330;
         var _loc1_:int = _dialogWidth - 12;
         var _loc8_:Boolean = false;
         var _loc2_:Sprite = new Sprite();
         _SafeStr_6711 = NineSplitSprite.INPUT_FIELD_HITCH.render(_loc4_,31);
         _loc2_.addChild(_SafeStr_6711);
         _SafeStr_6629.addChild(_loc2_);
         _loc2_.x = _loc5_;
         var _loc7_:Bitmap = null;
         var _loc3_:TextField = LoaderUI.createTextField(_context.getLocalization("onboarding.characters.tip","TIP: There are tons of Habbos created every day"),18,8309486,false,true,false,false);
         _loc3_.width = _loc4_ - 32;
         var _loc6_:TextField = LoaderUI.createTextField(_context.getLocalization("onboarding.creative.tip","be creative! You can also use these special characters"),18,8309486,false,true,false,false);
         _loc6_.width = _loc4_ - 32;
         _SafeStr_6736 = new Sprite();
         var _loc9_:Bitmap = LoaderUI.createBalloon(295,230,45,false,995918,"down");
         _loc9_.y = 90;
         _SafeStr_6736.addChild(_loc9_);
         _SafeStr_6736.addChild(_loc3_);
         _SafeStr_6736.addChild(_loc6_);
         _loc3_.x = 16;
         _loc3_.y = _loc9_.y + (_loc9_.height - (_loc3_.height + _loc6_.height)) / 2;
         _loc3_.width = 250;
         _SafeStr_6736.visible = false;
         _loc6_.x = 16;
         _loc6_.y = _loc3_.y + _loc3_.height + 20;
         _loc6_.width = 250;
         if(_loc7_ != null)
         {
            _SafeStr_6736.addChild(_loc7_);
            _loc7_.x = 16;
            _loc7_.y = int((_SafeStr_6736.height - _loc7_.height) / 2);
         }
         _SafeStr_6629.addChild(_SafeStr_6736);
         _SafeStr_6736.x = _loc5_;
         _inputDefaultString = _context.getLocalization("name","Enter name here");
         _SafeStr_6555 = LoaderUI.createTextField(_inputDefaultString,18,6710886,true,false,true,false);
         _SafeStr_6629.addChild(_SafeStr_6555);
         _SafeStr_6555.x = _loc2_.x + 16;
         _SafeStr_6555.y = _loc2_.y + int((_loc2_.height - _SafeStr_6555.height) / 2);
         _SafeStr_6555.width = _loc2_.width - 30;
         _SafeStr_6555.addEventListener("click",onInputClicked);
         _SafeStr_6555.addEventListener("change",onInputChange);
         _SafeStr_6793 = new icon_name_ok_png();
         _SafeStr_6629.addChild(_SafeStr_6793);
         _SafeStr_6793.y = _loc2_.y + int((_loc2_.height - _SafeStr_6793.height) / 2);
         _SafeStr_6793.x = _loc2_.x + _loc2_.width - _SafeStr_6793.width - 7;
         _SafeStr_7360 = new icon_name_alert_png();
         _SafeStr_6629.addChild(_SafeStr_7360);
         _SafeStr_7360.x = _SafeStr_6793.x;
         _SafeStr_7360.y = _SafeStr_6793.y;
         nameIsCorrect = false;
         _SafeStr_6743 = new WaitIndicator(_style);
         _SafeStr_6629.addChild(_SafeStr_6743);
         _SafeStr_6743.y = _loc2_.y + int(_loc2_.height / 2) + 2;
         _SafeStr_6743.x = _loc2_.x + _loc2_.width - int(_SafeStr_6793.width / 2) - 7;
         _SafeStr_6743.visible = false;
         _loc2_.addEventListener("click",onInputBackgroundClicked);
         _SafeStr_6629.y = -50;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6261 = "_-za"
 * @identifier _SafeCls_6500 = "icon_name_alert_png$001744dd42218bd68f1e935e66ee884b-1875724569"
 * @identifier _SafeCls_6501 = "icon_name_ok_png$c427d570e7f5faa3f1b7660cb21e7722-1610986289"
 * @identifier _SafeStr_6555 = "_-n15"
 * @identifier _SafeStr_6629 = "_-N1O"
 * @identifier _SafeStr_6711 = "_-S1e"
 * @identifier _SafeStr_6736 = "_-JK"
 * @identifier _SafeStr_6743 = "_-E2Y"
 * @identifier _SafeStr_6793 = "_-y1y"
 * @identifier _SafeStr_7360 = "_-61F"
 */
