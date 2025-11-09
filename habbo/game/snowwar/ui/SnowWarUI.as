package com.sulake.habbo.game.snowwar.ui
{
   import _SafePkg_291.Game2ExitGameMessageComposer;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.SnowWarAnimatedWindowElement;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class SnowWarUI implements _SafeCls_47, _SafeCls_4502
   {
      
      private static const EMPTY_AMMO_FLASH_FRAMES:int = 4;
      
      private static const EMPTY_AMMO_FRAME_LENGTH:int = 75;
      
      private static const SCORE_FLASH_FRAMES:int = 4;
      
      private static const SCORE_FRAME_LENGTH:int = 50;
      
      private static const MAX_SNOWBALLS:int = 5;
      
      private static const MAX_ENERGY:int = 5;
      
      private var _SafeStr_6568:SnowWarEngine;
      
      private var _SafeStr_7580:_SafeCls_5986;
      
      private var _snowballs:_SafeCls_5986;
      
      private var _SafeStr_6995:_SafeCls_5986;
      
      private var _SafeStr_6799:_SafeCls_5986;
      
      private var _SafeStr_3379:_SafeCls_5986;
      
      private var _SafeStr_7063:_SafeCls_5986;
      
      private var _checksumIndicatorColor:RGBColor;
      
      private var _tweenColor:RGBColor;
      
      private var _SafeStr_6735:_SafeCls_6139;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_3066:int = 1;
      
      private var _timeSinceLastUpdate:uint;
      
      private var _SafeStr_10061:int = -1;
      
      private var _SafeStr_8766:int = 5;
      
      private var _SafeStr_8827:_SafeCls_6139;
      
      private var _makingSnowballs:Boolean = false;
      
      private var _SafeStr_9607:int = 5;
      
      private var _SafeStr_8336:_SafeCls_6139;
      
      private var _SafeStr_7324:SnowWarAnimatedWindowElement;
      
      private var _emptyAmmoFlash:_SafeCls_6139;
      
      private var _emptyAmmoAnimation:SnowWarAnimatedWindowElement;
      
      private var _SafeStr_8258:_SafeCls_6139;
      
      private var _SafeStr_7717:int = 0;
      
      private var _scoreBackgroundAsset:String = "";
      
      private var _SafeStr_7312:Timer;
      
      private var _SafeStr_8684:Boolean;
      
      public function SnowWarUI(param1:SnowWarEngine)
      {
         super();
         _SafeStr_6568 = param1;
         _SafeStr_6568.windowManager.getDesktop(1).visible = false;
         _SafeStr_8684 = _SafeStr_6568.sessionDataManager.hasSecurity(4);
         if(_SafeStr_8684)
         {
            _checksumIndicatorColor = new RGBColor();
            _tweenColor = new RGBColor(16777215);
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_6568.windowManager.getDesktop(1).visible = true;
         _SafeStr_6568 = null;
         if(_SafeStr_7580)
         {
            _SafeStr_7580.dispose();
            _SafeStr_7580 = null;
         }
         if(_snowballs)
         {
            _SafeStr_8827 = null;
            _SafeStr_8336 = null;
            _emptyAmmoFlash = null;
            _snowballs.dispose();
            _snowballs = null;
         }
         if(_SafeStr_6995)
         {
            _SafeStr_8258 = null;
            _SafeStr_6995.dispose();
            _SafeStr_6995 = null;
         }
         if(_SafeStr_6799)
         {
            _SafeStr_6799.dispose();
            _SafeStr_6799 = null;
         }
         if(_SafeStr_3379)
         {
            _SafeStr_3379.dispose();
            _SafeStr_3379 = null;
         }
         if(_SafeStr_6735)
         {
            _SafeStr_6735.dispose();
            _SafeStr_6735 = null;
         }
         if(_emptyAmmoAnimation != null)
         {
            _emptyAmmoAnimation.dispose();
            _emptyAmmoAnimation = null;
         }
         if(_SafeStr_7063)
         {
            _SafeStr_7063.dispose();
            _SafeStr_7063 = null;
         }
         if(_SafeStr_7312)
         {
            _SafeStr_7312.removeEventListener("timerComplete",onTimerHider);
            _SafeStr_7312.stop();
            _SafeStr_7312 = null;
         }
         disposeLoadIcon();
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function init() : void
      {
         _SafeStr_7580 = WindowUtils.createWindow("snowwar_exit") as _SafeCls_5986;
         _SafeStr_7580.addEventListener("WME_CLICK",onExit);
         _SafeStr_7580.x = 0;
         _SafeStr_7580.y = 10;
         _snowballs = WindowUtils.createWindow("snowwar_snowballs") as _SafeCls_5986;
         var _loc1_:_SafeCls_5959 = _snowballs.findChildByName("make_snowball");
         _loc1_.addEventListener("WME_DOWN",onMakeSnowballDown);
         _loc1_.addEventListener("WME_UP",onMakeSnowballUp);
         _loc1_.addEventListener("WME_OUT",onMakeSnowballUp);
         _snowballs.center();
         _snowballs.x = 10;
         _SafeStr_8827 = _snowballs.findChildByName("makeSnowballImage") as _SafeCls_6139;
         _emptyAmmoFlash = _snowballs.findChildByName("emptyFlashImage") as _SafeCls_6139;
         _emptyAmmoFlash.visible = false;
         _emptyAmmoAnimation = new SnowWarAnimatedWindowElement(_SafeStr_6568.assets,_emptyAmmoFlash,"ui_no_balls_",4,75,true);
         _SafeStr_8336 = _snowballs.findChildByName("ballProgress") as _SafeCls_6139;
         _SafeStr_6995 = WindowUtils.createWindow("snowwar_own_stats") as _SafeCls_5986;
         _SafeStr_6995.x = 10;
         _SafeStr_6995.y = _SafeStr_6995.desktop.height - _SafeStr_6995.height - 10;
         _SafeStr_8258 = _SafeStr_6995.findChildByName("backgroundFlashImage") as _SafeCls_6139;
         updateUserImage();
         _SafeStr_3379 = WindowUtils.createWindow("snowwar_team_scores") as _SafeCls_5986;
         _SafeStr_3379.x = _SafeStr_3379.desktop.width - _SafeStr_3379.width - 10;
         _SafeStr_3379.y = 10;
         _SafeStr_6799 = WindowUtils.createWindow("snowwar_timer") as _SafeCls_5986;
         _SafeStr_6799.x = _SafeStr_6799.desktop.width - _SafeStr_6799.width - 50;
         _SafeStr_6799.y = 105;
         timer = 0;
         _SafeStr_6735 = WindowUtils.createWindow("counter") as _SafeCls_6139;
         _SafeStr_6735.center();
         if(_SafeStr_8684)
         {
            _SafeStr_6799.getChildByName("checksumIndicator").visible = true;
            _checksumIndicatorColor.fromInt(_SafeStr_6799.color);
         }
         _SafeStr_8766 = 5;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         updateUserImage();
      }
      
      private function updateUserImage() : void
      {
         var _loc1_:BitmapData = null;
         var _loc3_:String = _SafeStr_6568.sessionDataManager.figure;
         var _loc2_:String = _SafeStr_6568.sessionDataManager.gender;
         var _loc4_:_SafeCls_5991 = _SafeStr_6568.avatarManager.createAvatarImage(_loc3_,"h",_loc2_,this);
         if(_loc4_ != null)
         {
            _loc4_.setDirection("full",2);
            _loc1_ = _loc4_.getCroppedImage("head");
            _loc4_.dispose();
            WindowUtils.setElementImage(_SafeStr_6995.findChildByName("user_image"),_loc1_);
            _loc1_.dispose();
         }
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         return _SafeStr_6568.assets.getAssetByName(param1).content as BitmapData;
      }
      
      private function getElement(param1:_SafeCls_5986, param2:String) : _SafeCls_5959
      {
         return param1.findChildByName(param2);
      }
      
      private function onMakeSnowballDown(param1:WindowMouseEvent) : void
      {
         makeSnowballButtonPressed(true);
         if(_SafeStr_6568.makeSnowball())
         {
            startWaitingForSnowball();
         }
      }
      
      private function onMakeSnowballUp(param1:WindowMouseEvent) : void
      {
         makeSnowballButtonPressed(false);
      }
      
      public function startWaitingForSnowball() : void
      {
         if(_SafeStr_7324 != null)
         {
            _SafeStr_7324.dispose();
            _SafeStr_7324 = null;
         }
         _SafeStr_7324 = new SnowWarAnimatedWindowElement(_SafeStr_6568.assets,_SafeStr_8336,"load_",8);
         SnowWarEngine.playSound("HBSTG_snowwar_make_snowball");
      }
      
      public function stopWaitingForSnowball() : void
      {
         disposeLoadIcon();
         SnowWarEngine.stopSound("HBSTG_snowwar_make_snowball");
         if(_makingSnowballs)
         {
            onMakeSnowballDown(null);
         }
      }
      
      private function disposeLoadIcon() : void
      {
         if(_SafeStr_7324 != null)
         {
            _SafeStr_7324.dispose();
            _SafeStr_7324 = null;
         }
      }
      
      private function onExit(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_7063)
         {
            _SafeStr_7063 = WindowUtils.createWindow("snowwar_exit_confirmation") as _SafeCls_5986;
            _SafeStr_7063.findChildByName("yes").addEventListener("WME_CLICK",confirmationHandler);
            _SafeStr_7063.findChildByName("no").addEventListener("WME_CLICK",confirmationHandler);
            _SafeStr_7063.findChildByTag("close").addEventListener("WME_CLICK",confirmationHandler);
         }
         else
         {
            _SafeStr_7063.visible = true;
            _SafeStr_7063.activate();
         }
      }
      
      private function confirmationHandler(param1:WindowMouseEvent) : void
      {
         if(param1.window.name == "yes")
         {
            _SafeStr_6568.send(new Game2ExitGameMessageComposer());
            _SafeStr_6568.resetGameSession();
            _SafeStr_6568.resetRoomSession();
         }
         else
         {
            _SafeStr_7063.visible = false;
         }
      }
      
      public function set snowballs(param1:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _snowballs.findChildByName("ball_" + _loc3_).visible = _loc3_ < param1;
            _loc3_++;
         }
         _SafeStr_9607 = param1;
         var _loc2_:_SafeCls_5959 = _snowballs.findChildByName("ball_" + param1);
         if(_loc2_ != null)
         {
            _SafeStr_8336.x = _loc2_.x;
            _SafeStr_8336.y = _loc2_.y;
         }
      }
      
      public function set ownScore(param1:int) : void
      {
         WindowUtils.setCaption(_SafeStr_6995.findChildByName("personal_score"),param1.toString());
      }
      
      public function set timer(param1:int) : void
      {
         if(_SafeStr_8684)
         {
            if(_checksumIndicatorColor)
            {
               _checksumIndicatorColor.tweenTo(_tweenColor);
               _SafeStr_6799.getChildByName("checksumIndicator").color = _checksumIndicatorColor.rgb;
            }
         }
         if(_SafeStr_10061 == param1)
         {
            return;
         }
         _SafeStr_10061 = param1;
         var _loc2_:String = "" + int(param1 / 60);
         var _loc3_:String = "" + int(param1 % 60);
         if(int(_loc2_) < 10)
         {
            _loc2_ = "0" + _loc2_;
         }
         if(int(_loc3_) < 10)
         {
            _loc3_ = "0" + _loc3_;
         }
         WindowUtils.showElement(_SafeStr_6799,"time_left");
         WindowUtils.setCaption(_SafeStr_6799.findChildByName("time_left"),_loc2_ + ":" + _loc3_);
         if(param1 <= 5 && param1 > 0)
         {
            SnowWarEngine.playSound("HBST_call_for_help");
            if(!_SafeStr_7312)
            {
               _SafeStr_7312 = new Timer(500,1);
               _SafeStr_7312.addEventListener("timerComplete",onTimerHider);
            }
            _SafeStr_7312.reset();
            _SafeStr_7312.start();
         }
      }
      
      private function onTimerHider(param1:TimerEvent) : void
      {
         if(_SafeStr_6799)
         {
            WindowUtils.hideElement(_SafeStr_6799,"time_left");
         }
      }
      
      public function set hitPoints(param1:int) : void
      {
         if(_SafeStr_8766 != param1)
         {
            WindowUtils.setElementImage(getElement(_SafeStr_6995,"energy_bar"),getBitmap("ui_me_health_" + Math.min(5,param1)));
            _SafeStr_8766 = param1;
         }
      }
      
      public function showChecksumError(param1:uint) : void
      {
         if(_SafeStr_8684)
         {
            _SafeStr_6799.color = param1;
            if(_checksumIndicatorColor)
            {
               _checksumIndicatorColor.fromInt(param1);
            }
         }
      }
      
      public function initCounter() : void
      {
         _timeSinceLastUpdate = 0;
         _SafeStr_3066 = 1;
      }
      
      public function update(param1:uint) : void
      {
         updateAmmoDisplay();
         updateCounterImage(param1);
         updateScoreFlash(param1);
         updateTeamScores();
      }
      
      private function updateScoreFlash(param1:uint) : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_7717 > 0)
         {
            _loc2_ = _SafeStr_7717 / 50 + 1;
            if(_loc2_ > 4)
            {
               _SafeStr_7717 = 0;
               _SafeStr_8258.visible = false;
            }
            else
            {
               _SafeStr_7717 += param1;
               _SafeStr_8258.visible = true;
               WindowUtils.setElementImage(_SafeStr_8258,getBitmap(_scoreBackgroundAsset + _loc2_));
            }
         }
      }
      
      public function flashOwnScore(param1:Boolean) : void
      {
         _SafeStr_7717 = 1;
         _scoreBackgroundAsset = param1 ? "ui_me_plus_" : "ui_me_minus_";
      }
      
      private function updateAmmoDisplay() : void
      {
         _emptyAmmoFlash.visible = _SafeStr_9607 == 0 && _SafeStr_7324 == null;
      }
      
      private function updateCounterImage(param1:uint) : void
      {
         var _loc2_:BitmapData = null;
         var _loc3_:Point = null;
         var _loc5_:Boolean = false;
         _timeSinceLastUpdate += param1;
         if(_SafeStr_3066 < 6)
         {
            if(_timeSinceLastUpdate >= 1000)
            {
               _loc5_ = true;
               _timeSinceLastUpdate = 0;
            }
         }
         else if(_SafeStr_3066 < 11)
         {
            if(_timeSinceLastUpdate > 100)
            {
               _loc5_ = true;
               _timeSinceLastUpdate = 0;
            }
         }
         else if(_SafeStr_6735)
         {
            _SafeStr_6735.dispose();
            _SafeStr_6735 = null;
         }
         if(!_loc5_ || _SafeStr_2472 || !_SafeStr_6735)
         {
            return;
         }
         var _loc4_:BitmapDataAsset = _SafeStr_6568.assets.getAssetByName(padName("explosion",_SafeStr_3066)) as BitmapDataAsset;
         if(_loc4_)
         {
            _loc2_ = _loc4_.content as BitmapData;
            if(!_SafeStr_6735.bitmap)
            {
               _SafeStr_6735.bitmap = new BitmapData(_SafeStr_6735.width,_SafeStr_6735.height,true,16777215);
            }
            _SafeStr_6735.bitmap.fillRect(_SafeStr_6735.bitmap.rect,16777215);
            _loc3_ = new Point(-_loc4_.offset.x,-_loc4_.offset.y);
            _SafeStr_6735.bitmap.copyPixels(_loc2_,_loc2_.rect,_loc3_,null,null,true);
            _SafeStr_6735.invalidate();
         }
         _SafeStr_3066 = _SafeStr_3066 + 1;
      }
      
      private function padName(param1:String, param2:int, param3:int = 4) : String
      {
         var _loc4_:String = param2.toString();
         while(_loc4_.length < param3)
         {
            _loc4_ = "0" + _loc4_;
         }
         return param1 + _loc4_;
      }
      
      private function updateTeamScores() : void
      {
         var _loc1_:Array = _SafeStr_6568.gameArena.getTeamScores();
         if(_loc1_.length >= 2)
         {
            WindowUtils.setCaption(_SafeStr_3379.findChildByName("score_blue"),_loc1_[0]);
            WindowUtils.setCaption(_SafeStr_3379.findChildByName("score_red"),_loc1_[1]);
         }
      }
      
      private function makeSnowballButtonPressed(param1:Boolean) : void
      {
         if(_makingSnowballs != param1)
         {
            WindowUtils.setElementImage(_SafeStr_8827,getBitmap("ui_make_balls_" + (param1 ? "down" : "up")));
         }
         _makingSnowballs = param1;
      }
   }
}

class RGBColor
{
   
   private var _r:uint;
   
   private var _g:uint;
   
   private var _b:uint;
   
   private var _a:uint;
   
   public function RGBColor(param1:uint = 0)
   {
      super();
      fromInt(param1);
   }
   
   public function get r() : uint
   {
      return _r;
   }
   
   public function get g() : uint
   {
      return _g;
   }
   
   public function get b() : uint
   {
      return _b;
   }
   
   public function get a() : uint
   {
      return _a;
   }
   
   public function fromInt(param1:uint) : void
   {
      _a = param1 >> 24 & 0xFF;
      _r = param1 >> 16 & 0xFF;
      _g = param1 >> 8 & 0xFF;
      _b = param1 >> 0 & 0xFF;
   }
   
   public function get rgb() : uint
   {
      return _a << 24 | _r << 16 | _g << 8 | _b;
   }
   
   public function tweenTo(param1:RGBColor) : void
   {
      _a += (param1.a - a) / 24;
      _r += (param1.r - r) / 24;
      _g += (param1.g - g) / 24;
      _b += (param1.b - b) / 24;
   }
}

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_291 = "_-nj"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_3066 = "_-AK"
 * @identifier _SafeStr_3379 = "_-lF"
 * @identifier _SafeStr_6568 = "_-Yr"
 * @identifier _SafeStr_6735 = "_-H2K"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_6995 = "_-V1Q"
 * @identifier _SafeStr_7063 = "_-n1E"
 * @identifier _SafeStr_7312 = "_-M1i"
 * @identifier _SafeStr_7324 = "_-TL"
 * @identifier _SafeStr_7580 = "_-N2W"
 * @identifier _SafeStr_7717 = "_-C1n"
 * @identifier _SafeStr_8258 = "_-oD"
 * @identifier _SafeStr_8336 = "_-Ix"
 * @identifier _SafeStr_8684 = "_-D2Y"
 * @identifier _SafeStr_8766 = "_-gF"
 * @identifier _SafeStr_8827 = "_-D16"
 * @identifier _SafeStr_9607 = "_-a2"
 * @identifier _SafeStr_10061 = "_-M2e"
 */
