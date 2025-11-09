package com.sulake.habbo.friendbar.onBoardingHcSteps
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RandomAvatarCloudsAnimation extends Sprite
   {
      
      private static const cloud_1_1_png:Class = _SafeCls_6508;
      
      private static const cloud_1_2_png:Class = _SafeCls_6509;
      
      private static const cloud_1_3_png:Class = _SafeCls_6510;
      
      private static const cloud_1_4_png:Class = _SafeCls_6511;
      
      private static const cloud_2_1_png:Class = _SafeCls_6512;
      
      private static const cloud_2_2_png:Class = _SafeCls_6513;
      
      private static const cloud_2_3_png:Class = _SafeCls_6514;
      
      private static const cloud_2_4_png:Class = _SafeCls_6515;
      
      private static const cloud_3_1_png:Class = c3_1_png$46b02c657bbce715001e1d4686ad3c4d1460401361;
      
      private static const cloud_3_2_png:Class = c3_2_png$9d1d775eb8f0d4b9e5610a5488ea692c1461571410;
      
      private static const cloud_3_3_png:Class = c3_3_png$22b9cf23e5ee97f34a1a8fc83fcfa5c51466705875;
      
      private static const cloud_3_4_png:Class = c3_4_png$6366bc004b859e0a7ee0ffb0f84afa521467891308;
      
      private static const cloud_4_1_png:Class = c4_1_png$044846267c9c41d2c92ab5bd4c7af20136842386;
      
      private static const cloud_4_2_png:Class = c4_2_png$b29213b280e74b70f2a2d1aed3a9998033817107;
      
      private static const cloud_4_3_png:Class = c4_3_png$37f7631b5a666f8f52e2350082d374cc35003052;
      
      private static const cloud_4_4_png:Class = c4_4_png$691508e586c084f583e486e9f9ebfe6c35157293;
      
      private var _SafeStr_9342:Array;
      
      private var _SafeStr_9373:Array;
      
      private var _downFrames:Array;
      
      private var _SafeStr_9142:Array;
      
      private var _SafeStr_7520:Timer;
      
      private var _SafeStr_7107:int;
      
      private var _animationFrame:int;
      
      private var _SafeStr_7005:Sprite;
      
      private var _SafeStr_6884:Sprite;
      
      private var _SafeStr_7031:Sprite;
      
      private var _SafeStr_9368:Array = [-9,-8,-5,-3,3,5,8,9];
      
      private var _SafeStr_8998:int;
      
      public function RandomAvatarCloudsAnimation()
      {
         super();
         _SafeStr_9373 = [new cloud_1_1_png(),new cloud_1_2_png(),new cloud_1_3_png(),new cloud_1_4_png()];
         _SafeStr_9342 = [new cloud_2_1_png(),new cloud_2_2_png(),new cloud_2_3_png(),new cloud_2_4_png()];
         _downFrames = [new cloud_3_1_png(),new cloud_3_2_png(),new cloud_3_3_png(),new cloud_3_4_png()];
         _SafeStr_9142 = [new cloud_4_1_png(),new cloud_4_2_png(),new cloud_4_3_png(),new cloud_4_4_png()];
         addEventListener("addedToStage",onAddedToStage);
      }
      
      private function dispose() : void
      {
         if(_SafeStr_7520)
         {
            _SafeStr_7520.reset();
            _SafeStr_7520 = null;
         }
         while(numChildren > 0)
         {
            removeChildAt(0);
         }
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         _SafeStr_7031 = new Sprite();
         addChild(_SafeStr_7031);
         _SafeStr_7005 = new Sprite();
         addChild(_SafeStr_7005);
         _SafeStr_6884 = new Sprite();
         addChild(_SafeStr_6884);
         resetAnimation();
      }
      
      private function resetAnimation() : void
      {
         _SafeStr_7107 = 0;
         _animationFrame = 0;
         _SafeStr_7031.addChild(_downFrames[0]);
         _SafeStr_7031.x = 75;
         _SafeStr_7031.y = 140;
         _SafeStr_7005.addChild(_SafeStr_9342[0]);
         _SafeStr_7005.x = 30;
         _SafeStr_7005.y = 115;
         _SafeStr_6884.addChild(_SafeStr_9373[0]);
         _SafeStr_6884.x = 85;
         _SafeStr_6884.y = 110;
         _SafeStr_7031.visible = true;
         _SafeStr_7005.visible = true;
         _SafeStr_6884.visible = true;
      }
      
      public function startAnimation() : void
      {
         resetAnimation();
         if(!_SafeStr_7520)
         {
            _SafeStr_7520 = new Timer(80);
            _SafeStr_7520.addEventListener("timer",onAnimateTimer);
         }
         var _loc1_:int = Math.round(Math.random() * (_SafeStr_9368.length - 1));
         _SafeStr_8998 = _SafeStr_9368[_loc1_];
         _SafeStr_7520.start();
      }
      
      private function onAnimateTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_7520 == null)
         {
            return;
         }
         _SafeStr_7107 = _SafeStr_7107 + 1;
         if(_SafeStr_7107 > 2 && _SafeStr_7107 < 5)
         {
            _animationFrame = 1;
         }
         else if(_SafeStr_7107 > 4 && _SafeStr_7107 < 7)
         {
            _animationFrame = 2;
         }
         else if(_SafeStr_7107 > 6 && _SafeStr_7107 < 9)
         {
            _animationFrame = 3;
         }
         else if(_SafeStr_7107 >= 9)
         {
            _SafeStr_7031.visible = false;
            _SafeStr_7005.visible = false;
            _SafeStr_6884.visible = false;
         }
         _SafeStr_7031.removeChildAt(0);
         _SafeStr_7005.removeChildAt(0);
         _SafeStr_6884.removeChildAt(0);
         _SafeStr_7031.addChild(_downFrames[_animationFrame]);
         _SafeStr_7005.addChild(_SafeStr_9342[_animationFrame]);
         _SafeStr_6884.addChild(_SafeStr_9373[_animationFrame]);
         var _loc2_:int = Math.round(Math.random() * 10);
         if(_loc2_ % 2 != 0)
         {
            _SafeStr_6884.removeChildAt(0);
            _SafeStr_6884.addChild(_SafeStr_9142[_animationFrame]);
         }
         else
         {
            _SafeStr_7031.removeChildAt(0);
            _SafeStr_7031.addChild(_SafeStr_9142[_animationFrame]);
         }
         if(_SafeStr_7107 <= 9)
         {
            _SafeStr_6884.x += 10 + Math.random() * 5;
            _SafeStr_6884.y -= _SafeStr_8998;
            _SafeStr_7005.x -= 10 + Math.random() * 5;
            _SafeStr_7005.y -= _SafeStr_8998;
            _SafeStr_7031.y += _SafeStr_8998 * 1.3;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6508 = "c1_1_png$cc5b841413be571efd24138ca4547da4-515408553"
 * @identifier _SafeCls_6509 = "c1_2_png$04bd22811be67af3d809785c0af99c2b-515287600"
 * @identifier _SafeCls_6510 = "c1_3_png$0e9337f564abfadec51d152b9e2452e0-514085807"
 * @identifier _SafeCls_6511 = "c1_4_png$83de6edb90b2c7e3777229d33274aa50-525499182"
 * @identifier _SafeCls_6512 = "c2_1_png$0ab3033fbc6f8d0039207b3daf2bf40d-1402884080"
 * @identifier _SafeCls_6513 = "c2_2_png$132f29cac550707ad02b63ba50b8a746-1401714543"
 * @identifier _SafeCls_6514 = "c2_3_png$c035109f9d22a3a813da146d512b3b7d-1404706030"
 * @identifier _SafeCls_6515 = "c2_4_png$14dcf47deaedeb0465c16dc9fd55713d-1403520109"
 * @identifier _SafeStr_6884 = "_-311"
 * @identifier _SafeStr_7005 = "_-Bi"
 * @identifier _SafeStr_7031 = "_-A1O"
 * @identifier _SafeStr_7107 = "_-t1p"
 * @identifier _SafeStr_7520 = "_-22"
 * @identifier _SafeStr_8998 = "_-nT"
 * @identifier _SafeStr_9142 = "_-d0"
 * @identifier _SafeStr_9342 = "_-CL"
 * @identifier _SafeStr_9368 = "_-11o"
 * @identifier _SafeStr_9373 = "_-Mf"
 */
